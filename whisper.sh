#!/usr/bin/env bash
set -euo pipefail

echo "=== Install prerequisites ==="
sudo zypper refresh
sudo zypper install -y git make cmake gcc12 gcc12-c++ libstdc++-devel wget

echo "=== Clone whisper.cpp ==="
cd /usr/local/src
if [ ! -d whisper.cpp ]; then
  sudo git clone https://github.com/ggerganov/whisper.cpp.git
  sudo chown -R $USER:$USER whisper.cpp
fi
cd whisper.cpp

echo "=== Clean and build with GCC12 ==="
rm -rf build
CC=gcc-12 CXX=g++-12 cmake -S . -B build \
  -DCMAKE_CXX_STANDARD=17 \
  -DGGML_NATIVE=OFF -DGGML_AVX=OFF -DGGML_F16C=OFF -DGGML_FMA=OFF -DGGML_AVX2=OFF -DGGML_AVX512=OFF \
  -DWHISPER_SDL=OFF
cmake --build build -j"$(nproc)"

echo "=== Prepare /opt/whisper directories ==="
sudo mkdir -p /opt/whisper/bin /opt/whisper/models

echo "=== Copy binaries ==="
sudo cp build/bin/whisper-cli /opt/whisper/bin/
sudo cp build/bin/whisper-server /opt/whisper/bin/ || true

echo "=== Download model (small) ==="
cd models
./download-ggml-model.sh small
sudo cp ggml-small.bin /opt/whisper/models/

echo "=== Symlink whisper-cli into /usr/local/bin ==="
sudo ln -sf /opt/whisper/bin/whisper-cli /usr/local/bin/whisper-cli

echo "=== Done ==="
echo "Test with: whisper-cli -m /opt/whisper/models/ggml-small.bin -f /path/to/test.wav -oj -osrt -ovtt"
