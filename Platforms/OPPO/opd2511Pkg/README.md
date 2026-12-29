# opd2511Pkg — OPPO Pad 5 Pro (`OPD2511` CN) UEFI Platform

Mu-Silicium + UniXNU UEFI platform package for **OPPO Pad 5 Pro (`OPD2511` CN / SM8850P)** (global variant: `OPD2512`), paired with [`UniXNU-opd2511`](https://github.com/zhangxucheng018/UniXNU-opd2511).

- Forked from sister OnePlus Pad 3 Pro (`uefi-iceland` branch `iceland` @ `4972f097`, remote `upstream`, target unit confirmed as **16 GB RAM / 512 GB UFS 4.1**). See [CHANGELOG.md](CHANGELOG.md) for the sync baseline and inherited commits.
- Keeps `Platforms/OnePlus/icelandPkg/` intact so `git fetch upstream && git merge upstream/iceland` cleanly updates the shared `Opd2513UfsLogDxe` driver.
- **Sync updates**:
  ```sh
  git fetch upstream
  git merge upstream/iceland
  ```
- **Before booting on real `OPD2511` hardware**:
  1. Replace the temporary sister FDT reference in `opd2511.fdf` with your live `OPD2511` `/sys/firmware/fdt`.
  2. Re-verify `Library/MemoryMapLib/MemoryMapLib.c` (full 16 GB LPDDR5X map from `uefi-iceland@4972f097`) against live `OPD2511` `/proc/iomem` and FDT before first boot (adjust if using 8 GB / 12 GB RAM variants).
  3. Verify `rawdump` LBAs in `Platforms/OnePlus/icelandPkg/Drivers/Opd2513UfsLogDxe/Opd2513UfsLogDxe.c` (`49736..115271` inherited from `OPD2513`).
  4. Verify `Resources/Configs/opd2511.toml` `[uefi_fd]` base/size (`0xC6900000 / 0x300000`).
