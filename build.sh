#!/usr/bin/bash

set -euo pipefail

WINE_COMMIT="6a4bd25bb98dd0a840bef4a5ee8e8f4e07f3a987"
BUILD_DIR="${HOME}/build-wine"
TARGET_DIR="${HOME}/build-target"

curl -Lfo wine.tar.gz "https://gitlab.winehq.org/wine/wine/-/archive/${WINE_COMMIT}.tar.gz"
tar -xf wine.tar.gz
cd "wine-${WINE_COMMIT}"

mkdir -p "${TARGET_DIR}"
./configure --enable-archs=i386,x86_64 --without-oss --disable-winemenubuilder --disable-tests --prefix "${BUILD_DIR}"
make -j"$(nproc)"
make install

ls -la "${BUILD_DIR}/bin"

rm -rfv "${BUILD_DIR}/bin/wine" "${BUILD_DIR}/bin/wine-preloader"
cp "${BUILD_DIR}/bin/wine64" "${BUILD_DIR}/bin/wine"

tar -Jcf "${TARGET_DIR}/build-wine.tar.xz" "${BUILD_DIR}"

ls -la "${TARGET_DIR}"
