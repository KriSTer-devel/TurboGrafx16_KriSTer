# TurboGrafx-16 / PC Engine / Super CD-ROM² (Turbo Duo) for KriSTer (AMD Kria KV260)

KV260 port of **TurboGrafx-16 / PC Engine / Super CD-ROM² (Turbo Duo)** (`tg16`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Console
- **Status:** **VERIFIED LIVE HDMI PASS (HuCard + Super CD-ROM² / CDDA)**
- **Live HDMI Output:** `270x231` (256-wide) / `360x231` (320-wide) @ `59.83 Hz` (`60.06 Hz` on 262-line titles), `AXI_ERR=0`, advancing frame counter, verified stereo audio (`AUD_PEAK` hardware meter)
- **HuCard Verification:** Verified live HDMI gameplay/title output + PSG audio on `.pce` HuCards via HP0 32 MB DDR4 (`use_sdr=0`, hardware-fenced inside KV260 reserved PL DDR4 aperture)
- **Super CD-ROM² / Turbo Duo Verification:**
  - Verified Super CD-ROM² System Card v3.00 BIOS boot (automatic US bit-swap & region detection)
  - Verified full `EXT_BUS` (`CD_GET`/`CD_SET`) SCSI command handshake (`TESTUNIT`, `GETDIRINFO`, `READ6`, `SAPSP`, `SAPEP`, `READSUBQ`) and `ioctl` (`WIDE=1`) sector/CDDA/subcode streaming
  - Verified CD data boot + 44.1 kHz stereo CDDA audio playback across `.cue/.iso/.wav`, single-BIN `.cue/.bin`, MAME CHD v5 (`.chd`), and 15-track Audio CD playback in the NEC Super CD-ROM² CD Player
  - *(No ROMs, BIOSes, disc images, bitstreams, or screenshots are distributed in this repository)*
- **PLL:** VCO `902.083 MHz` (err `0.0084%`)
- **Vivado 2024.1 Utilization (`xck26-sfvc784-2LV-c`):** `26,798` LUTs (`22.88%`), `22,885` FFs (`9.77%`), `117` BRAM tiles (`81.25%`), `30` URAM (`46.88%`), `15` DSP48E2 (`1.20%`)
- **Timing Closure:** `WNS = +0.116 ns`, `TNS = 0.000 ns`, `WHS = +0.010 ns`, `THS = 0.000 ns`

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/TurboGrafx16_MiSTer](https://github.com/MiSTer-devel/TurboGrafx16_MiSTer)
- **Upstream Commit:** `604c8c720826`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, `p17_hps_ext.v`, `p19_ddram.sv`, `p20_cache_2way.sv`, palette/volume `.mem` init tables, and Vivado-patched upstream RTL)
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
4. Deploy the generated `.bit.bin` and `kv260/tg16.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained HuCard ROMs in `/media/fat/games/TGFX16/` and Super CD-ROM² BIOS (`cd_bios.rom`) + CD images (`.cue/.bin`, `.cue/.iso/.wav`, or `.chd`) in `/media/fat/games/TGFX16-CD/`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/TurboGrafx16_MiSTer`.
