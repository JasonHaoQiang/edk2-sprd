# T618 (Unisoc Tiger) SoC DSC
# Based on UMS512 (T610) with eMMC adaptation from SC9832E
# T618: 2x Cortex-A75 (2.0GHz) + 6x Cortex-A55 (1.8GHz), Mali-G52 MP2
# Storage: eMMC (not UFS)

[Defines]
SOC_PLATFORM = t618
USE_PHYSICAL_TIMER = TRUE
!include Silicon/Spreadtrum/SprdPkg/SprdCommonDsc.inc

[PcdsFixedAtBuild.common]
# Memory map - T618
gArmTokenSpaceGuid.PcdSystemMemoryBase|0x80000000
gArmTokenSpaceGuid.PcdSystemMemorySize|0xFDFA0000
gArmTokenSpaceGuid.PcdCpuVectorBaseAddress|0x9ff8c000
gArmTokenSpaceGuid.PcdArmArchTimerFreqInHz|26000000
gArmTokenSpaceGuid.PcdArmArchTimerSecIntrNum|29
gArmTokenSpaceGuid.PcdArmArchTimerIntrNum|30
gArmTokenSpaceGuid.PcdGicDistributorBase|0x12000000
gArmTokenSpaceGuid.PcdGicRedistributorsBase|0x12040000
gEfiMdeModulePkgTokenSpaceGuid.PcdAcpiDefaultOemRevision|0x00000850
gEmbeddedTokenSpaceGuid.PcdPrePiStackBase|0x9FF90000
gEmbeddedTokenSpaceGuid.PcdPrePiStackSize|0x00040000
gEmbeddedTokenSpaceGuid.PcdPrePiCpuIoSize|44
gSprdTokenSpaceGuid.PcdUefiMemPoolBase|0xA0000000
gSprdTokenSpaceGuid.PcdUefiMemPoolSize|0x2E000000
gSprdTokenSpaceGuid.PcdMipiFrameBufferAddress|0x9E000000
gArmPlatformTokenSpaceGuid.PcdCoreCount|8
gArmPlatformTokenSpaceGuid.PcdClusterCount|2

# eMMC configuration (T618 uses eMMC, not UFS)
gSprdTokenSpaceGuid.PcdEmmcEnable|TRUE
gSprdTokenSpaceGuid.PcdEmmcBaseAddr|0x70300000

# USB Mass Storage
gSprdTokenSpaceGuid.UsbMassStorage|TRUE

# SimpleInit
gSimpleInitTokenSpaceGuid.PcdDeviceTreeStore|0x84150000
gSimpleInitTokenSpaceGuid.PcdLoggerdUseConsole|FALSE

# UART
gSprdTokenSpaceGuid.PcdDebugUartPortBase|0x70100000
gSprdTokenSpaceGuid.PcdMipiFrameBufferPixelBpp|32
gSprdTokenSpaceGuid.PcdSprdUsbOtgEnable|FALSE

[LibraryClasses.common]
AslUpdateLib|Silicon/Spreadtrum/SprdPkg/Library/DxeAslUpdateLib/DxeAslUpdateLib.inf
PlatformMemoryMapLib|Silicon/Spreadtrum/t618/Library/PlatformMemoryMapLib/PlatformMemoryMapLib.inf
PlatformPeiLib|Silicon/Spreadtrum/t618/Library/PlatformPeiLib/PlatformPeiLib.inf
PlatformPrePiLib|Silicon/Spreadtrum/t618/Library/PlatformPrePiLib/PlatformPrePiLib.inf
SpdPlatformDevicesLib|Silicon/Spreadtrum/t618/Library/SpdPlatformDevicesLib/SpdPlatformDevicesLib.inf
SOCSmbiosInfoLib|Silicon/Spreadtrum/t618/Library/SOCSmbiosInfoLib/SOCSmbiosInfoLib.inf

[Components.common]
!include Platform/Spreadtrum/t618/dxe.dsc.inc
