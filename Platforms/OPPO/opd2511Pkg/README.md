# opd2511Pkg — OPPO Pad 5 Pro (`OPD2511` CN) UEFI Platform

Mu-Silicium + UniXNU UEFI platform package for **OPPO Pad 5 Pro (`OPD2511` CN / SM8850P)** (global variant: `OPD2512`), paired with [`UniXNU-opd2511`](https://github.com/zhangxucheng018/UniXNU-opd2511).

- Forked from sister OnePlus Pad 3 Pro (`uefi-iceland` branch `iceland` @ `76af4c5`, remote `upstream`). See [CHANGELOG.md](CHANGELOG.md) for the sync baseline, inherited commits, and pending upstream commits.
- Keeps `Platforms/OnePlus/icelandPkg/` intact so `git fetch upstream && git merge upstream/iceland` cleanly updates the shared `Opd2513UfsLogDxe` driver.
- **Sync updates**:
  ```sh
  git fetch upstream
  git merge upstream/iceland
  ```
- **Before booting on real `OPD2511` hardware**:
  1. Replace the temporary sister FDT reference in `opd2511.fdf` with your live `OPD2511` `/sys/firmware/fdt`.
  2. Update `Library/MemoryMapLib/MemoryMapLib.c` from live `OPD2511` `/proc/iomem` and FDT (especially for 8 GB / 12 GB RAM variants).
  3. Verify `rawdump` LBAs in `Platforms/OnePlus/icelandPkg/Drivers/Opd2513UfsLogDxe/Opd2513UfsLogDxe.c` (`49736..115271` inherited from `OPD2513`).
  4. Verify `Resources/Configs/opd2511.toml` `[uefi_fd]` base/size (`0xC6900000 / 0x300000`).
