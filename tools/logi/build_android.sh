#!/usr/bin/env bash
# Run from Glitter's checkout with pristine, pinned native and adapter sources.
set -euo pipefail
native=$(realpath "${1:?path to rwkv-mobile}")
adapter=$(realpath "${2:?path to rwkv_mobile_flutter}")
ndk=${ANDROID_NDK_HOME:?Android NDK r28c is required}
tools=$(cd "$(dirname "$0")" && pwd)
build="${RUNNER_TEMP:-/tmp}/glitter-native-build"

test "$(git -C "$native" rev-parse HEAD)" = ae3ca4b97ad8d33710f6e9e4f338458b8f84ff10
git -C "$native" apply "$tools/runtime.patch"
cp "$tools/logi_chat.h" "$tools/glitter_probe.h" "$native/src/"
g++ -std=c++17 -I"$native/src" "$tools/test_chat.cpp" -o "$native/test_glitter_template"
"$native/test_glitter_template" assets/config/chat/rwkv_vocab_v20230424.txt
# Token probability inspector: math, exact agreement with the pinned sampler, recorder, binary format.
g++ -std=c++17 -O2 -DHALF_ENABLE_F16C_INTRINSICS=0 -I"$native/src" "$tools/test_probe.cpp" "$native/src/sampler.cpp" -o "$native/test_glitter_probe"
"$native/test_glitter_probe" test/session/fixtures/token_probe_golden.bin

# Match the upstream arm64 release's backend matrix.
cmake -S "$native" -B "$build" -G Ninja \
    -DCMAKE_TOOLCHAIN_FILE="$ndk/build/cmake/android.toolchain.cmake" \
    -DANDROID_NDK="$ndk" -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-28 \
    -DCMAKE_BUILD_TYPE=Release -DBUILD_EXAMPLES=OFF -DENABLE_SERVER=OFF \
    -DENABLE_NCNN_BACKEND=ON -DENABLE_WEBRWKV_BACKEND=ON -DENABLE_QNN_BACKEND=ON \
    -DENABLE_MTK_NP7_BACKEND=ON -DENABLE_MTK_NP9_BACKEND=ON -DENABLE_PALM_BACKEND=ON \
    -DENABLE_TTS=ON -DENABLE_VISION=ON -DENABLE_WHISPER=ON
cmake --build "$build" --parallel 3
dest="$adapter/android/src/main/jniLibs/arm64-v8a"
mkdir -p "$dest"
for lib in librwkv_mobile.so librwkv_mtk_np7.so librwkv_mtk_np9.so; do
    install -m 644 "$build/$lib" "$dest/$lib"
    "$ndk/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-strip" --strip-unneeded "$dest/$lib"
done
