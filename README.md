
# 🛠️ CMake C/C++ Template (Windows Optimized)

A modern, lightweight C/C++ starter template tailored for Windows. Designed for high performance using the LLVM toolchain and Ninja.

[Watch the Video Tutorial](https://www.google.com/search?q=) | [Linux Version](https://www.google.com/search?q=./linux-guide.md)

## 🚀 Features

* **Compiler:** Clang (LLVM)
* **Build System:** Ninja
* **Package Manager:** VCPKG
* **Editors:** Fully compatible with VS Code, VS Codium, and Helix.

---

## 📦 1. Installation

### Prerequistes (via Winget)

Run in PowerShell/CMD:

```sh
winget install -e --id LLVM.LLVM Kitware.CMake Ninja-build.Ninja Microsoft.VisualStudio.BuildTools

```

### Package Manager (via Scoop)

```sh
# Install Scoop
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
irm get.scoop.sh | iex

# Install VCPKG
scoop bucket add main
scoop install vcpkg

```

---

## ⚙️ 2. Configuration

### Environment Variables

1. Press `Win + I` > Search **"System Environment Variables"**.
2. In **Path**, add: `C:\Program Files\LLVM\bin`.

> **Note:** Scoop handles the VCPKG path automatically.

### Setup the Template

```sh
git clone <your-repo-url>
cd <your-repo-name>

```

### Edit `CMakePresets.json`

Update the `CMAKE_TOOLCHAIN_FILE` path with your Windows username:

```json
"CMAKE_TOOLCHAIN_FILE": "C:/Users/YOUR_USER/scoop/apps/vcpkg/current/scripts/buildsystems/vcpkg.cmake"

```

---

## 💻 3. Editor Setup

### VS Code / Codium

1. Install the **C/C++ Extension Pack**.
2. `Ctrl + Shift + P` ➔ **CMake: Select a Kit**.
3. Select: `clang x86_64-pc-windows-msvc`.


---

## 📚 4. Managing Libraries (VCPKG)

### Add a Library

1. Find a package on [vcpkg.io](https://vcpkg.io/en/packages).
2. Add it to `vcpkg.json`:

```json
{ "dependencies": ["raylib"] }

```

3. **Rebuild:**

```sh
cmake -S . -B build -G Ninja
cmake --build build

```

### Remove a Library

1. Remove the line from `vcpkg.json`.
2. Delete the `/build` folder and reconfigure.

---

## 🛠️ Quick Commands

| Action | Command |
| --- | --- |
| **Configure** | `cmake -S . -B build -G Ninja` |
| **Build** | `cmake --build build` |
| **Run** | `./build/main.exe` |
| **Clean** | `rm -rf build` |

---
# c-cpp-template
