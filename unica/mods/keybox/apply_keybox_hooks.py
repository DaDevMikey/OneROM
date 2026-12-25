#!/usr/bin/env python3
"""Apply KeyboxImitationHooks and KeymasterUtils patches independent of dex index."""
from pathlib import Path
import re
import sys


def find_smali(fw_dir: Path, rel_path: str) -> Path:
    matches = sorted(fw_dir.glob(f"smali*/{rel_path}"))
    if not matches:
        raise FileNotFoundError(f"Could not find {rel_path} under {fw_dir}")
    return matches[0]


def inject_after_locals(text: str, method_header: str, snippet: str, marker: str, min_locals: int = 1) -> str:
    if marker in text:
        return text
    pat = re.compile(
        r"(" + re.escape(method_header) + r"\n\s*\.locals )(\d+)((?:\n\s*\.annotation\b.*?\n\s*\.end annotation)*)\s*\n",
        re.S,
    )
    m = pat.search(text)
    if not m:
        raise RuntimeError(f"Method not found: {method_header}")
    locals_count = max(int(m.group(2)), min_locals)
    replacement = f"{m.group(1)}{locals_count}{m.group(3)}\n\n{snippet}\n\n"
    return text[: m.start()] + replacement + text[m.end() :]


def patch_keystore2(fw_dir: Path) -> None:
    p = find_smali(fw_dir, "android/security/KeyStore2.smali")
    text = p.read_text(encoding="utf-8")
    if "KeyboxImitationHooks;->setSecurityLevel" not in text:
        pat = re.compile(
            r"(\.method static synthetic (?:blacklist )?lambda\$getSecurityLevel\$\d+\(ILandroid/system/keystore2/IKeystoreService;\)Landroid/security/KeyStoreSecurityLevel;\n"
            r"\s*\.locals )1(.*?)"
            r"invoke-interface \{p1, p0\}, Landroid/system/keystore2/IKeystoreService;->getSecurityLevel\(I\)Landroid/system/keystore2/IKeystoreSecurityLevel;\s+"
            r"move-result-object p0\s+"
            r"invoke-direct \{v0, p0\}, Landroid/security/KeyStoreSecurityLevel;-><init>\(Landroid/system/keystore2/IKeystoreSecurityLevel;\)V",
            re.S,
        )
        def repl(m):
            return (
                f"{m.group(1)}2{m.group(2)}"
                "invoke-interface {p1, p0}, Landroid/system/keystore2/IKeystoreService;->getSecurityLevel(I)Landroid/system/keystore2/IKeystoreSecurityLevel;\n\n"
                "    move-result-object v1\n\n"
                "    invoke-direct {v0, v1}, Landroid/security/KeyStoreSecurityLevel;-><init>(Landroid/system/keystore2/IKeystoreSecurityLevel;)V\n\n"
                "    invoke-static {v1, p0}, Lio/mesalabs/unica/KeyboxImitationHooks;->setSecurityLevel(Landroid/system/keystore2/IKeystoreSecurityLevel;I)V"
            )
        new_text, n = pat.subn(repl, text, count=1)
        if n != 1:
            raise RuntimeError("Failed to patch KeyStore2.lambda$getSecurityLevel")
        p.write_text(new_text, encoding="utf-8")
    print(f"  + Patched {p.relative_to(fw_dir)}")


def patch_security_level_proxy(fw_dir: Path) -> None:
    p = find_smali(fw_dir, "android/system/keystore2/IKeystoreSecurityLevel$Stub$Proxy.smali")
    text = p.read_text(encoding="utf-8")
    hooks = [
        (
            "createOperation(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;Z)Landroid/system/keystore2/CreateOperationResponse;",
            "    invoke-static {p1, p2}, Lio/mesalabs/unica/KeyboxImitationHooks;->onCreateOperation(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;)Landroid/system/keystore2/CreateOperationResponse;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_createOperation\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_createOperation",
            "onCreateOperation",
        ),
        (
            "deleteKey(Landroid/system/keystore2/KeyDescriptor;)V",
            "    invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_keybox_deleteKey\n\n"
            "    return-void\n\n"
            "    :unica_keybox_deleteKey",
            "onDeleteKey",
        ),
        (
            "generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;I[B)Landroid/system/keystore2/KeyMetadata;",
            "    invoke-static {p1, p2, p3}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGenerateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;)Landroid/system/keystore2/KeyMetadata;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_generateKey\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_generateKey",
            "onGenerateKey",
        ),
        (
            "importKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;I[B)Landroid/system/keystore2/KeyMetadata;",
            "    invoke-static {p1, p3, p5}, Lio/mesalabs/unica/KeyboxImitationHooks;->onImportKey(Landroid/system/keystore2/KeyDescriptor;[Landroid/hardware/security/keymint/KeyParameter;[B)Landroid/system/keystore2/KeyMetadata;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_importKey\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_importKey",
            "onImportKey",
        ),
    ]
    for sig, snippet, marker in hooks:
        # Match either `public blacklist <sig>` or `public <sig>`
        m = re.search(r"\.method public (?:blacklist )?" + re.escape(sig), text)
        if not m:
            raise RuntimeError(f"Method not found in SecurityLevel Proxy: {sig}")
        text = inject_after_locals(text, m.group(0), snippet, marker, min_locals=1)
    p.write_text(text, encoding="utf-8")
    print(f"  + Patched {p.relative_to(fw_dir)}")


def patch_keystore_service_proxy(fw_dir: Path) -> None:
    p = find_smali(fw_dir, "android/system/keystore2/IKeystoreService$Stub$Proxy.smali")
    text = p.read_text(encoding="utf-8")
    hooks = [
        (
            "deleteKey(Landroid/system/keystore2/KeyDescriptor;)V",
            "    invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_keybox_deleteKey\n\n"
            "    return-void\n\n"
            "    :unica_keybox_deleteKey",
            "onDeleteKey",
        ),
        (
            "getKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;",
            "    invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGetKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_getKeyEntry\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_getKeyEntry",
            "onGetKeyEntry",
        ),
        (
            "getNumberOfEntries(IJ)I",
            "    invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGetNumberOfEntries(I)Ljava/lang/Integer;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_getNumberOfEntries\n\n"
            "    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I\n\n"
            "    move-result p0\n\n"
            "    return p0\n\n"
            "    :unica_keybox_getNumberOfEntries",
            "onGetNumberOfEntries",
        ),
        (
            "grant(Landroid/system/keystore2/KeyDescriptor;II)Landroid/system/keystore2/KeyDescriptor;",
            "    invoke-static {p1, p2, p3}, Lio/mesalabs/unica/KeyboxImitationHooks;->onGrant(Landroid/system/keystore2/KeyDescriptor;II)Landroid/system/keystore2/KeyDescriptor;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_grant\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_grant",
            "onGrant",
        ),
        (
            "listEntries(IJ)[Landroid/system/keystore2/KeyDescriptor;",
            "    invoke-static {p1}, Lio/mesalabs/unica/KeyboxImitationHooks;->onListEntries(I)[Landroid/system/keystore2/KeyDescriptor;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_listEntries\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_listEntries",
            "onListEntries",
        ),
        (
            "listEntriesBatched(IJLjava/lang/String;)[Landroid/system/keystore2/KeyDescriptor;",
            "    invoke-static {p1, p4}, Lio/mesalabs/unica/KeyboxImitationHooks;->onListEntriesBatched(ILjava/lang/String;)[Landroid/system/keystore2/KeyDescriptor;\n\n"
            "    move-result-object v0\n\n"
            "    if-eqz v0, :unica_keybox_listEntriesBatched\n\n"
            "    return-object v0\n\n"
            "    :unica_keybox_listEntriesBatched",
            "onListEntriesBatched",
        ),
        (
            "ungrant(Landroid/system/keystore2/KeyDescriptor;I)V",
            "    invoke-static {p1, p2}, Lio/mesalabs/unica/KeyboxImitationHooks;->onUngrant(Landroid/system/keystore2/KeyDescriptor;I)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_keybox_ungrant\n\n"
            "    return-void\n\n"
            "    :unica_keybox_ungrant",
            "onUngrant",
        ),
        (
            "updateSubcomponent(Landroid/system/keystore2/KeyDescriptor;[B[B)V",
            "    invoke-static {p1, p2, p3}, Lio/mesalabs/unica/KeyboxImitationHooks;->onUpdateSubcomponent(Landroid/system/keystore2/KeyDescriptor;[B[B)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_keybox_updateSubcomponent\n\n"
            "    return-void\n\n"
            "    :unica_keybox_updateSubcomponent",
            "onUpdateSubcomponent",
        ),
    ]
    for sig, snippet, marker in hooks:
        m = re.search(r"\.method public (?:blacklist )?" + re.escape(sig), text)
        if not m:
            raise RuntimeError(f"Method not found in KeystoreService Proxy: {sig}")
        text = inject_after_locals(text, m.group(0), snippet, marker, min_locals=1)
    p.write_text(text, encoding="utf-8")
    print(f"  + Patched {p.relative_to(fw_dir)}")


def patch_ec_mappings(fw_dir: Path) -> None:
    p = find_smali(fw_dir, "com/android/internal/org/bouncycastle/jcajce/provider/asymmetric/EC$Mappings.smali")
    text = p.read_text(encoding="utf-8")
    marker = "KeyPairGenerator.ECDSA"
    if marker not in text:
        snippet = (
            '    const-string v0, "KeyPairGenerator.EC"\n\n'
            '    const-string v1, "com.android.internal.org.bouncycastle.jcajce.provider.asymmetric.ec.KeyPairGeneratorSpi$EC"\n\n'
            "    invoke-interface {p1, v0, v1}, Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;->addAlgorithm(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            '    const-string v0, "KeyPairGenerator.ECDSA"\n\n'
            '    const-string v1, "com.android.internal.org.bouncycastle.jcajce.provider.asymmetric.ec.KeyPairGeneratorSpi$ECDSA"\n\n'
            "    invoke-interface {p1, v0, v1}, Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;->addAlgorithm(Ljava/lang/String;Ljava/lang/String;)V"
        )
        m = re.search(r"\.method public (?:blacklist )?configure\(Lcom/android/internal/org/bouncycastle/jcajce/provider/config/ConfigurableProvider;\)V", text)
        if not m:
            raise RuntimeError("EC$Mappings.configure not found")
        text = inject_after_locals(text, m.group(0), snippet, marker, min_locals=2)
        p.write_text(text, encoding="utf-8")
    print(f"  + Patched {p.relative_to(fw_dir)}")


def patch_keymaster_utils(fw_dir: Path) -> None:
    p = find_smali(fw_dir, "android/security/keystore2/KeymasterUtils.smali")
    text = p.read_text(encoding="utf-8")
    if "persist.sys.unica.keybox" not in text:
        snippet = (
            '    const-string v0, "persist.sys.unica.keybox"\n\n'
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :unica_keybox_real_keymint\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :unica_keybox_real_keymint"
        )
        m = re.search(r"\.method public static (?:blacklist )?isKeyMintDevice\(I\)Z", text)
        if not m:
            raise RuntimeError("KeymasterUtils.isKeyMintDevice not found")
        text = inject_after_locals(text, m.group(0), snippet, "persist.sys.unica.keybox", min_locals=4)
        p.write_text(text, encoding="utf-8")
    print(f"  + Patched {p.relative_to(fw_dir)}")


def main() -> None:
    fw_dir = Path(sys.argv[1])
    patch_keystore2(fw_dir)
    patch_security_level_proxy(fw_dir)
    patch_keystore_service_proxy(fw_dir)
    patch_ec_mappings(fw_dir)
    patch_keymaster_utils(fw_dir)


if __name__ == "__main__":
    main()
