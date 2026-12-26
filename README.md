# TurboGrafx-16 / PC Engine for KriSTer (AMD Kria KV260)

KV260 port of **TurboGrafx-16 / PC Engine** (`tg16`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **VERIFIED LIVE HDMI PASS**
- **Live HDMI Output:** 256x224 @ 59.82 Hz, AXI_ERR=0
- **Test Media:** PC Engine HuCard ROM (.pce) *(no ROMs or BIOS files are included in this repository)*
- **PLL:** VCO `902.083 MHz` (err `0.0084%`)

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/TurboGrafx16_MiSTer](https://github.com/MiSTer-devel/TurboGrafx16_MiSTer)
- **Upstream Commit:** `604c8c720826`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_tg16_kv260.tcl`), clock-domain constraints (`core_async_clks.xdc`), drop-in core manifest (`tg16.kvcore`), and `manifest.json`

## Building & Deploying

1. Clone the shared KriSTer base repositories alongside this core:
   ```bash
   git clone https://github.com/KriSTer-devel/Template_KriSTer.git
   git clone https://github.com/KriSTer-devel/Main_KriSTer.git
   git clone https://github.com/KriSTer-devel/TurboGrafx16_KriSTer.git
   ```
2. Clone the upstream MiSTer core at commit `604c8c720826`:
   ```bash
   git clone https://github.com/MiSTer-devel/TurboGrafx16_MiSTer.git TurboGrafx16_KriSTer/upstream
   git -C TurboGrafx16_KriSTer/upstream checkout 604c8c720826
   ```
3. Run Vivado 2024.1 in batch mode:
   ```bash
   export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
   export UPSTREAM_CORE_DIR="$(pwd)/TurboGrafx16_KriSTer/upstream"
   vivado -mode batch -source TurboGrafx16_KriSTer/kv260/build_tg16_kv260.tcl
   ```
4. Deploy the generated `.bit.bin` and `kv260/tg16.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained ROMs on `/media/fat/games`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/TurboGrafx16_MiSTer`.
