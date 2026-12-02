#!/usr/bin/bash

set -euo pipefail

WINE_COMMIT="6a4bd25bb98dd0a840bef4a5ee8e8f4e07f3a987"
WINE_VERSION="11.23"

BUILD_DIR="${HOME}/build-wine"
BUILD_TARGET="${HOME}/build-target"

curl -Lo wine.tar.gz https://gitlab.winehq.org/wine/wine/-/archive/"${WINE_COMMIT}".tar.gz
tar -xf wine.tar.gz
cd ./wine-"${WINE_COMMIT}"

mkdir "${BUILD_TARGET}"
./configure --enable-archs=i386,x86_64 --without-oss --disable-winemenubuilder --disable-tests --prefix "${BUILD_DIR}"
make -j"$(nproc)"

rm -rfv "${BUILD_DIR}"/bin/wine "${BUILD_DIR}"/bin/wine-preloader "${BUILD_DIR}"/lib/wine/i386-unix
cp "${BUILD_DIR}"/bin/wine64 "${BUILD_DIR}"/bin/wine

tar -Jcf "${BUILD_DIR}".tar.xz "${BUILD_DIR}"
mv "${BUILD_DIR}".tar.xz "${BUILD_TARGET}"

echo "Done"
ls -la "${BUILD_TARGET}"
