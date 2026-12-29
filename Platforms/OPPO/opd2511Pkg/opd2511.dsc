##
#  OPPO Pad 5 Pro CN (OPD2511, SM8850P) Mu-Silicium + UniXNU DSC
#  Forked from sister OnePlus Pad 3 Pro (OPD2513 / uefi-iceland@76af4c5). Global variant: OPD2512.
#
#  SPDX-License-Identifier: BSD-2-Clause-Patent
##

[Defines]
  PLATFORM_NAME                  = opd2511
  PLATFORM_GUID                  = 7A4C2B91-8D5F-4E2A-9B10-251100000001
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/opd2511Pkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = opd2511Pkg/opd2511.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0

  # 0 = Pure open-source Mu/EDK2 drivers (keeps ABL continuous splash display active).
  # 1 = Also load stock vendor DXE modules (reserved for later if needed).
  OPD2513_VENDOR_HW              = 0

  # SM8850P (canoe / kaanapali)
  SOC_TYPE                       = 0
  OPD2513_UFS_AUTOREBOOT         = 0
  OPD2513_WDT_SELFTEST           = 0
  OPD2513_GUARDIAN_SELFTEST      = 0

!include KaanapaliPkg/KaanapaliPkg.dsc.inc

[PcdsFixedAtBuild]
  # DDR Memory
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000

  # UEFI Stack (inherited from sister OPD2513; verify inside OPD2511 low RAM)
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0xC6E0D000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  # SMBIOS (OPPO Pad 5 Pro CN / OPD2511)
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"OPPO"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Pad 5 Pro"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"OPD2511"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"OPD2511"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"OPD2511"

  # Simple Frame Buffer (3392x2400 dual-DSI LCD; confirm panel timing on OPD2511)
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferWidth|3392
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferHeight|2400
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  # UniXNU AdvancedLogDxe QR export device model identifier
  gUniXNUPkgTokenSpaceGuid.PcdUniXNUDeviceModel|"opd2511"

  # Capture DEBUG_INFO (UniXNU / DarwinBoot logs) alongside WARN/ERROR/LOAD in AdvancedLogger
  gEfiMdePkgTokenSpaceGuid.PcdDebugPrintErrorLevel|0x8000004F

  # Platform PEI
  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"

[LibraryClasses]
  # Memory & QCOM Board Libraries (OPD2511-specific overrides)
  MemoryMapLib|opd2511Pkg/Library/MemoryMapLib/MemoryMapLib.inf
  ConfigurationMapLib|opd2511Pkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf

  # UniXNU & FDT Libraries
  HobLib|MdePkg/Library/DxeHobLib/DxeHobLib.inf
  FdtLib|MdePkg/Library/BaseFdtLib/BaseFdtLib.inf
  UniXNULib|UniXNUPkg/Library/UniXNULib/UniXNULib.inf

  # Advanced Logger & QR Exporter Libraries (mirrors DXE logs to FrameBufferSerialPortLib + RAM)
  AdvancedLoggerAccessLib|AdvLoggerPkg/Library/AdvancedLoggerAccessLib/AdvancedLoggerAccessLib.inf
  QrEncoderLib|MsGraphicsPkg/Library/QrEncoderLib/QrEncoderLib.inf
  AssertLib|AdvLoggerPkg/Library/AssertLib/AssertLib.inf
  AdvancedLoggerHdwPortLib|AdvLoggerPkg/Library/AdvancedLoggerHdwPortLib/AdvancedLoggerHdwPortLib.inf

[LibraryClasses.common.DXE_CORE]
  DebugLib|AdvLoggerPkg/Library/BaseDebugLibAdvancedLogger/BaseDebugLibAdvancedLogger.inf
  AdvancedLoggerLib|AdvLoggerPkg/Library/AdvancedLoggerLib/DxeCore/AdvancedLoggerLib.inf

[LibraryClasses.common.DXE_DRIVER, LibraryClasses.common.UEFI_DRIVER, LibraryClasses.common.UEFI_APPLICATION]
  DebugLib|AdvLoggerPkg/Library/BaseDebugLibAdvancedLogger/BaseDebugLibAdvancedLogger.inf
  AdvancedLoggerLib|AdvLoggerPkg/Library/AdvancedLoggerLib/Dxe/AdvancedLoggerLib.inf

[Components]
  # UniXNU Boot Manager, Payload RamDisk, DarwinBoot Loader, QR Firmware Log Exporter, and shared SM8850P UFS Log Dumper
  UniXNUPkg/Application/UniXNU/UniXNU.inf
  UniXNUPkg/Driver/UniXNUDxe/UniXNUDxe.inf
  UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.inf
  UniXNUPkg/Driver/AdvancedLogDxe/AdvancedLogDxe.inf
  DarwinBootPkg/Driver/DarwinBoot.inf
  Platforms/OnePlus/icelandPkg/Drivers/Opd2513UfsLogDxe/Opd2513UfsLogDxe.inf
  MdeModulePkg/Universal/Disk/DiskIoDxe/DiskIoDxe.inf
  FatPkg/EnhancedFatDxe/Fat.inf

[BuildOptions]
  *_*_AARCH64_CC_FLAGS = -DOPD2513_UFS_AUTOREBOOT=$(OPD2513_UFS_AUTOREBOOT) -DOPD2513_WDT_SELFTEST=$(OPD2513_WDT_SELFTEST) -DOPD2513_GUARDIAN_SELFTEST=$(OPD2513_GUARDIAN_SELFTEST)
