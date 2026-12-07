#!/usr/bin/env bash
# Build Luminosity on Debian / Raspberry Pi OS (Trixie or Bookworm).
#   ./deploy/pi/build.sh          full build (Sound2Light, audio, video)
#   ./deploy/pi/build.sh lite     lightweight build for Raspberry Pi 3B+ (no QtMultimedia)
# Set INSTALL_DEPS=1 to apt-get install the build dependencies first.
# Set JOBS to limit parallel compile jobs (default: 2, safe on a 1 GB Pi).
set -euo pipefail

VARIANT="${1:-full}"
JOBS="${JOBS:-2}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BUILD_DIR="${BUILD_DIR:-$ROOT/build-$VARIANT}"

DEPS="build-essential qtbase5-dev qtbase5-private-dev qtdeclarative5-dev libqt5svg5-dev \
qtquickcontrols2-5-dev libasound2-dev"
if [ "$VARIANT" != "lite" ]; then
    DEPS="$DEPS qtmultimedia5-dev"
fi

if [ "${INSTALL_DEPS:-0}" = "1" ]; then
    SUDO=""; [ "$(id -u)" != "0" ] && SUDO="sudo"
    $SUDO apt-get update
    # shellcheck disable=SC2086
    $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends $DEPS
fi

QMAKE_ARGS=("CONFIG+=release")
if [ "$VARIANT" = "lite" ]; then
    QMAKE_ARGS+=("CONFIG+=lite")
fi

mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"
qmake "${QMAKE_ARGS[@]}" "$ROOT/src/luminosus.pro"
make -j"$JOBS"
strip luminosus
mv -f luminosus luminosity
echo "Built: $BUILD_DIR/luminosity ($VARIANT)"
