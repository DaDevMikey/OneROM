#!/usr/bin/env bash
#
# OneROM Build Helper
#

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
cd "$DIR"

print_usage()
{
    cat <<'EOF'
Usage: ./build.sh [beyond1lte|beyond2lte] [options]

Build OneROM Zeta 9.5. The default target is beyond1lte.

Options:
  --debug       Enable early ADB and USB debugging.
  --release     Build with USB debugging disabled (default).
  --status TEXT Set the ROM status shown in Settings (default: Public Beta).
  -f, --force   Rebuild and repackage all work.
  --smart-build Reuse cached partition images/dat.br when unchanged.
  --keep-smart-build-files  Alias for --smart-build.
  --no-rom-zip  Patch partitions without creating a flashable ZIP.
  -h, --help    Show this help text.

The legacy --9.5/--oneui9.5 options are accepted but no longer needed.
EOF
}

case "${1:-}" in
    -h|--help)
        print_usage
        exit 0
        ;;
esac

TARGET="beyond1lte"
MAKE_ARGS=()
STATUS_ARGS=()

while [ "$#" -gt 0 ]; do
    case "$1" in
        "beyond1lte" | "beyond2lte")
            TARGET="$1"
            ;;
        "--status")
            if [ "$#" -lt 2 ]; then
                echo "Error: --status requires text, for example: --status \"Public Beta\"" >&2
                exit 1
            fi
            STATUS_ARGS+=("--status" "$2")
            shift
            ;;
        "--9.5" | "--oneui9.5")
            # Kept as a no-op for compatibility with older build commands.
            ;;
        *)
            MAKE_ARGS+=("$1")
            ;;
    esac
    shift
done

echo "=========================================================="
echo " Starting OneROM Zeta 9.5 Build for $TARGET"
echo " Source Donor: Galaxy S26 Ultra Beta 4 (SM-S948B / S948BXXU7ZZLF)"
echo " Target Base: Exynos 9820 HALs / OneKernel"
echo " Build Engine: OneROM Native"
echo " Status: ${STATUS_ARGS[1]:-Public Beta}"
echo "=========================================================="

ENV_ARGS=("$TARGET" "${STATUS_ARGS[@]}")
for arg in "${MAKE_ARGS[@]}"; do
    [[ "$arg" == "--debug" ]] && ENV_ARGS+=("--debug")
done
source buildenv.sh "${ENV_ARGS[@]}"

bash scripts/make_rom.sh "${MAKE_ARGS[@]}"
