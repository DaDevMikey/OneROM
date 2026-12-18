#!/usr/bin/env python3
import re
import sys
from pathlib import Path


def patch_update_check_activity(smali_path: Path) -> bool:
    src = smali_path.read_text(encoding="utf-8")
    orig = src

    # 0. Implement View.OnClickListener directly on UpdateCheckActivity
    if "# interfaces" not in src:
        src = re.sub(
            r"(\.source [^\n]+\n)",
            r"\1\n# interfaces\n.implements Landroid/view/View$OnClickListener;\n",
            src,
            count=1,
        )
    elif "Landroid/view/View$OnClickListener;" not in src:
        src = src.replace(
            "# interfaces\n",
            "# interfaces\n.implements Landroid/view/View$OnClickListener;\n",
            1,
        )

    # 1. Replace button label in onCreate() with "Powered by DaManMikey" and re-bind setListeners()
    btn_pat = re.compile(
        r"const p1, 0x[0-9a-fA-F]+\s+"
        r"invoke-virtual \{p0, p1\}, Landroid/content/Context;->getString\(I\)Ljava/lang/String;\s+"
        r"move-result-object p1\s+"
        r"const-string v0, \"\"\s+"
        r"invoke-virtual \{p0, v0, p1\}, Lcom/idm/fotaagent/enabler/ui/common/BaseActivity\$Managed\$WithButtons;->setButtons\(Ljava/lang/CharSequence;Ljava/lang/CharSequence;\)V"
    )
    btn_rep = (
        'const-string p1, "Powered by DaManMikey"\n\n'
        '    const-string v0, ""\n\n'
        '    invoke-virtual {p0, v0, p1}, Lcom/idm/fotaagent/enabler/ui/common/BaseActivity$Managed$WithButtons;->setButtons(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V\n\n'
        '    invoke-virtual {p0}, Lcom/idm/fotaagent/enabler/ui/updatecheck/UpdateCheckActivity;->setListeners()V'
    )
    src, n1 = btn_pat.subn(btn_rep, src, count=1)

    # 2. Replace setListeners() to attach `this` directly as View.OnClickListener
    set_pat = re.compile(
        r"\.method public setListeners\(\)V\s+.*?\.end method",
        flags=re.S,
    )
    set_rep = (
        ".method public setListeners()V\n"
        "    .locals 1\n\n"
        "    iget-object v0, p0, Lcom/idm/fotaagent/enabler/ui/common/BaseActivity$Managed$WithButtons;->btHighEmphasis:Landroid/widget/Button;\n\n"
        "    if-eqz v0, :cond_0\n\n"
        "    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V\n\n"
        "    :cond_0\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onClick(Landroid/view/View;)V\n"
        "    .locals 0\n\n"
        "    invoke-direct {p0}, Lcom/idm/fotaagent/enabler/ui/updatecheck/UpdateCheckActivity;->runInitByUser()V\n\n"
        "    return-void\n"
        ".end method"
    )
    src, n2 = set_pat.subn(set_rep, src, count=1)

    # 3. Replace runInitByUser() with a brief OneROM info AlertDialog
    run_pat = re.compile(
        r"\.method private runInitByUser\(\)V\s+.*?\.end method",
        flags=re.S,
    )
    run_rep = (
        ".method private runInitByUser()V\n"
        "    .locals 3\n\n"
        "    new-instance v0, Landroid/app/AlertDialog$Builder;\n\n"
        "    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V\n\n"
        '    const-string v1, "OneROM Zeta 9.5"\n\n'
        "    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;\n\n"
        '    const-string v1, "Version: 9.5.0.4 (Android 17 QPR2)\\\\nBase: One UI 9.5 Beta 4 (S948BXXU7ZZLF)\\\\nKernel: OneKernel-9.5\\\\nDeveloper: DaManMikey"\n\n'
        "    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;\n\n"
        '    const-string v1, "OK"\n\n'
        "    const/4 v2, 0x0\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;\n\n"
        "    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;\n\n"
        "    return-void\n"
        ".end method"
    )
    src, n3 = run_pat.subn(run_rep, src, count=1)

    if n1 == 0 and n2 == 0 and n3 == 0:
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
