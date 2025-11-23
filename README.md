# Whisper.cpp Installation Script (openSUSE)

This README describes a shell script that automates building and installing **whisper.cpp** on openSUSE using **GCC 12**, placing binaries and models under `/opt/whisper`, and exposing `whisper-cli` system-wide.

---


The script performs the following steps:

1. Installs required development packages (`git`, `make`, `cmake`, `gcc12`, etc.).
2. Clones the **whisper.cpp** repository into `/usr/local/src`.
3. Builds whisper.cpp with **GCC 12** using CMake.
4. Disables AVX/AVX2/AVX512/F16C/FMA for broader CPU compatibility.
5. Installs binaries into `/opt/whisper/bin`.
6. Downloads the **ggml-small** Whisper model.
7. Installs the model into `/opt/whisper/models`.
8. Creates a symlink so `whisper-cli` can be run system-wide.

---

## 🛠 Requirements

- openSUSE Leap or Tumbleweed  
- Root/sudo privileges  
- Internet connection  

---

## 🚀 Installation

Save the script as `whisper.sh`, then run:

```bash
chmod +x whisper.sh
sudo ./whisper.sh


````
| Component          | Location                          |
| ------------------ | --------------------------------- |
| whisper-cli binary | `/opt/whisper/bin/whisper-cli`    |
| whisper-server     | `/opt/whisper/bin/whisper-server` |
| Whisper models     | `/opt/whisper/models/`            |
| Global symlink     | `/usr/local/bin/whisper-cli`      |


##Test
```
whisper-cli \
  -m /opt/whisper/models/ggml-small.bin \
  -f /path/to/audio.wav \
  -oj -osrt -ovtt




