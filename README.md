# Custom DXVK Build Pipeline for Snapdragon 685 (Adreno 610)

Custom-compiled **DXVK (DirectX 9/10/11 to Vulkan)** translation layer optimized for **Qualcomm Snapdragon 685 (Adreno 610 GPU)** paired with **Mesa Turnip** on **Winlator 11.x**.

## Download
Unduh paket siap pakai (`DXVK-SD685-Winlator11.tzst`) melalui halaman **[Releases](../../releases/latest)**, lalu impor ke menu **DXVK** di Winlator 11.x.

## Technical Highlights
- **Cross-Compilation:** Built on Arch Linux targeting Windows PE (`x86_64` & `i686`) via `mingw-w64-gcc`, Meson, and Ninja.
- **Low-Memory & Async Tuning:** Custom C++ patch (`dxvk_sd685_lowmem.patch`) enabling asynchronous shader pipeline compilation and capping chunk overhead to 32 MB for LPDDR4X devices.
- **Config Generator:** Included C++ utility (`dxvk_config_generator.cpp`) that outputs a tuned `dxvk.conf` for Adreno 610.

## Build Instructions (Arch Linux)
1. `sudo pacman -S --needed mingw-w64-gcc glslang zstd meson ninja`
2. `./build_dxvk.sh`
