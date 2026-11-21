#!/usr/bin/env bash
# ==============================================================================
# Program: play.sh
# Programmer: Ethan-da-Tech-Wizard
# Last Modified: November 21, 2026
# Purpose: One-click local launcher for Fashion City (Fashion).
#          Cross-platform detection across macOS, Linux, and Windows/WSL.
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_FILE="${SCRIPT_DIR}/index.html"

if [[ ! -f "${TARGET_FILE}" ]]; then
    echo "[-] Error: ${TARGET_FILE} not found." >&2
    exit 1
fi

echo "===================================================="
echo " 👗 Launching Fashion City"
echo "===================================================="
echo "[*] Opening ${TARGET_FILE} in default browser..."

if [[ "$OSTYPE" == "darwin"* ]]; then
    open "${TARGET_FILE}"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if command -v xdg-open >/dev/null 2>&1; then
        xdg-open "${TARGET_FILE}"
    else
        echo "[-] Could not find xdg-open. Open ${TARGET_FILE} in your browser manually."
    fi
else
    echo "[-] Unrecognized platform. Please open ${TARGET_FILE} manually."
fi

echo "[+] Done. Enjoy creating styles in Fashion City!"
