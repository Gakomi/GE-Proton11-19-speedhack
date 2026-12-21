#!/usr/bin/env bash
set -euo pipefail

logs="$RUNNER_TEMP/proton-logs"
mkdir -p "$logs"

if [[ ! $BUILD_NAME =~ ^[[:alnum:]][[:alnum:]_.+-]*$ ]]; then
    echo "Invalid build name: $BUILD_NAME" >&2
    exit 1
fi

git submodule update --init --filter=tree:0 --recursive 2>&1 | tee "$logs/submodules.log"
trap 'find . -type f -name "*.rej" -print > "$logs/rejects.log"' ERR
bash -x ./patches/protonprep-valve-staging.sh 2>&1 | tee "$logs/patch.log"
# Strip binaries at compile time to save space on the runner.
patch --batch -Np1 -F0 -i .github/patches/0001-build-strip-binaries-early.patch 2>&1 | tee -a "$logs/patch.log"
trap - ERR
bash .github/scripts/verify-speedhack.sh "$logs/rejects.log" 2>&1 | tee "$logs/verification.log"

mkdir -p build
cd build
../configure.sh --build-name="$BUILD_NAME" --container-engine=docker 2>&1 | tee "$logs/configure.log"
make -j"$(nproc)" V=1 VERBOSE=1 redist 2>&1 | tee "$logs/build.log"
sha512sum -c "$BUILD_NAME.sha512sum" 2>&1 | tee "$logs/checksum.log"
