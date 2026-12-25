#!/usr/bin/env python3
import re
import sys
from pathlib import Path


def patch_update_check_activity(smali_path: Path) -> bool:
    """Redirect FotaAgent's UpdateCheckActivity directly to OneROMUpdater."""
    src = smali_path.read_text(encoding="utf-8")
    orig = src

    redirect_pat = re.compile(
        r"(\.method public onCreate\(Landroid/os/Bundle;\)V\s+\.(?:registers|locals) \d+\s+)(.*?)(\.end method)",
        flags=re.S,
    )
    redirect_body = (
        "invoke-super {p0, p1}, Lcom/idm/fotaagent/enabler/ui/common/BaseActivity$Managed$WithButtons$WithInformation;->onCreate(Landroid/os/Bundle;)V\n\n"
        "    :try_start_onerom\n"
        "    new-instance p1, Landroid/content/Intent;\n\n"
        '    const-string v0, "com.onerom.updater.SOFTWARE_UPDATE_SETTINGS"\n\n'
        "    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V\n\n"
        "    const/high16 v0, 0x2000000\n\n"
        "    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;\n\n"
        "    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V\n"
        "    :try_end_onerom\n"
        "    .catch Ljava/lang/Exception; {:try_start_onerom .. :try_end_onerom} :catch_onerom\n\n"
        "    goto :cond_done\n\n"
        "    :catch_onerom\n"
        "    move-exception p1\n\n"
        "    :cond_done\n"
        "    invoke-virtual {p0}, Landroid/app/Activity;->finish()V\n\n"
        "    return-void\n"
    )
    # Ensure at least 1 local (v0) or 3 registers (p0, p1, v0)
    def repl(m):
        header = re.sub(r"\.registers \d+", ".registers 3", m.group(1))
        header = re.sub(r"\.locals \d+", ".locals 1", header)
        return header + redirect_body + m.group(3)

    src, n = redirect_pat.subn(repl, src, count=1)
    if n == 0:
        return False

    if src != orig:
        smali_path.write_text(src, encoding="utf-8")
    return True


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <FotaAgent_apktool_dir>", file=sys.stderr)
        return 1

    decoded = Path(sys.argv[1])
    targets = list(decoded.glob("smali*/com/idm/fotaagent/enabler/ui/updatecheck/UpdateCheckActivity.smali"))
    if not targets:
        print("Error: UpdateCheckActivity.smali not found", file=sys.stderr)
        return 1

    for t in targets:
        if not patch_update_check_activity(t):
            print(f"Error: failed to patch {t}", file=sys.stderr)
            return 1
        print(f"Patched {t}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
