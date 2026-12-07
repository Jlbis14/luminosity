#!/usr/bin/env bash
# Start Luminosity full screen without a desktop (Qt eglfs on the KMS driver).
# Used by luminosity.service. Run it from a text console, not from inside a desktop session.
BIN="${LUMINOSITY_BIN:-/opt/luminosity/luminosity}"

export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-eglfs}"
export QT_QPA_EGLFS_INTEGRATION="${QT_QPA_EGLFS_INTEGRATION:-eglfs_kms}"
export QT_QPA_EGLFS_HIDECURSOR="${QT_QPA_EGLFS_HIDECURSOR:-1}"
# The Pi 3B+ GPU is slow at multisampling; vertex antialiasing is cheaper:
export QSG_ANTIALIASING_METHOD="${QSG_ANTIALIASING_METHOD:-vertex}"
# Touch screens are picked up through evdev/libinput automatically.

exec "$BIN" "$@"
