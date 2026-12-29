# CHANGELOG — `uefi-opd2511` 与上游 `uefi-iceland` 同步更新日志

记录 **OPPO Pad 5 Pro 国行版（`OPD2511`；海外版为 `OPD2512`）** 的 `opd2511Pkg` 与上游 [`UniXNU/uefi-iceland`](https://github.com/UniXNU/uefi-iceland)（`upstream/iceland`）的同步基线、已继承提交与待同步提交。

---

## 1. 当前同步基线（截至 2026-12-29）

| 本地分支 / 基线 | 上游远端 | 当前 `upstream/iceland` HEAD | 状态 |
| --- | --- | --- | --- |
| `opd2511`（分叉自 `76af4c5b`，已合入至 `4972f097`，完整历史） | `UniXNU/uefi-iceland` (`iceland`) | `4972f097` | **已与上游对齐（0 条落后）** |

---

## 2. `opd2511` 同步操作记录

| 日期 | `opd2511` 提交 | 对应 `upstream` 基线 | 变更内容 | `OPD2511` 本地适配差异 |
| --- | --- | --- | --- | --- |
| 2026-12-29 | `df02ef9` | `uefi-iceland@76af4c5b` | 初始化平台包（原命名 `opd2512Pkg`）与配置文件，并补全完整历史（`unshallow`） | SMBIOS 改为 `OPPO / Pad 5 Pro`，复用 `Platforms/OnePlus/icelandPkg/Drivers/Opd2513UfsLogDxe` 与临时 FDT 引用 |
| 2026-12-29 | `f6209dd` | `upstream/iceland` fetched -> `4972f097` | 新增 `CHANGELOG.md` 并更新 `README.md` 链接 | 文档更新 |
| 2026-12-29 | `b0c1ccf` | `uefi-iceland@76af4c5b` | 将仓库、分支、平台包 `opd2512Pkg`、`opd2512.{dec,dsc,fdf}` 及 `Resources/Configs/opd2512.toml` 重命名为国行版 `opd2511`（保留 `OPD2512` 作为海外版说明） | `PLATFORM_GUID`、`FvNameGuid` 与 `MemoryMapLib`/`ConfigurationMapLib` 的 `FILE_GUID` 尾段更新为 `25110001`；`PcdUniXNUDeviceModel="opd2511"` |
| 2026-12-29 | *(本提交)* | `uefi-iceland@4972f097` | 合入 `upstream/iceland`（`iceland: expose full 16GB LPDDR5X memory map regions`），同步更新 `opd2511Pkg/Library/MemoryMapLib/MemoryMapLib.c`（目标机确认为 **16 GB RAM / 512 GB UFS 4.1**） | 保留 `High_RAM_Low1`、`High_RAM_Low2` 与 `High_RAM`（`0x8C0000000 + 0x33FDA0000`）三段 16 GB 映射；实机启动前仍需用 `OPD2511` `/proc/iomem` 与 FDT 复核 |

---

## 3. 待同步：上游 `upstream/iceland` 新增提交（未合入）

无（当前已同步至 `4972f097`）。

---

## 4. 已继承基线：`uefi-iceland` 历史提交（`2e8de45c..76af4c5b`）

| 日期 | 提交 | 变更摘要 |
| --- | --- | --- |
| 2026-12-27 | `4972f097` | iceland: expose full 16GB LPDDR5X memory map regions |
| 2026-12-01 | `76af4c5b` | iceland: add verified Core-5 PSCI Guardian watchdog (zero-900E) and fix APRIORI icelandPkg path |
| 2026-12-01 | `deeead0d` | Rename UEFI platform package from opd2513Pkg to icelandPkg |
| 2026-12-01 | `e90dcf29` | opd2513: bind UEFI_DRIVER to AdvancedLogger for full DARWINBOOT logs and disable Gunyah WDT bite (900E) |
| 2026-12-01 | `82bc5b39` | opd2513: add embedded FAT32 payload, 12 GiB high RAM, 20s Gunyah HW WDT at ExitBootServices, and DEBUG_INFO |
| 2026-12-01 | `eb43ebab` | opd2513: fix UFSHCI UTRD DW7, skip SMMU, add HIBERN8 SSU wake |
| 2026-12-01 | `f7c3a594` | Include Protocol/AdvancedLogger.h before AdvancedLoggerAccessLib.h |
| 2026-12-01 | `64d565c9` | Add Opd2513UfsLogDxe SM8850P UFS 4.1 bounded rawdump log writer and auto-return |
| 2026-12-01 | `e1aa373a` | Disable RamManagerDxe under pure-Mu mode and publish x0 EntryArg HOB for UniXNURamDiskDxe |
| 2026-12-01 | `6e90718e` | Enable AdvancedLoggerHdwPortLib so DXE logs mirror to framebuffer |
| 2026-12-01 | `6e0e21a5` | Remove sheng-only FrameBufferFontScale/Delay PCDs |
| 2026-12-01 | `89306194` | Disable ArmSmmuDetach under Gunyah EL2 in SEC and set FB font scale 3 |
| 2026-12-01 | `d7dc7933` | Fix BootShim ARM64 image_size and add D/I-cache maintenance before jump |
| 2026-12-01 | `1d4f37f3` | Remove sheng-only PcdBuildXblHobs from opd2513.dsc |
| 2026-12-01 | `2e8de45c` | Add OnePlus Pad 3 Pro (OPD2513, SM8850P) UniXNU UEFI platform package |
