[Defines]
VENDOR_NAME = SPRD
PLATFORM_NAME = t618_tablet
PLATFORM_GUID = 93171d88-fb26-4a63-9149-d7219e457cac
PLATFORM_VERSION = 0.1
DSC_SPECIFICATION = 0x00010019
OUTPUT_DIRECTORY = Build/$(PLATFORM_NAME)
SUPPORTED_ARCHITECTURES = AARCH64
BUILD_TARGETS = DEBUG|RELEASE
SKUID_IDENTIFIER = DEFAULT
FLASH_DEFINITION = Platform/Spreadtrum/t618/t618.fdf
DEVICE_DXE_FV_COMPONENTS = Platform/SPRD/t618/t618_tablet/t618_tablet.fdf.inc

!include Platform/Spreadtrum/t618/t618.dsc

[BuildOptions.common]
GCC:*_*_AARCH64_CC_FLAGS = -DENABLE_SIMPLE_INIT -DLOW_RAM

[PcdsFixedAtBuild.common]
gSprdTokenSpaceGuid.PcdMipiFrameBufferWidth|1920
gSprdTokenSpaceGuid.PcdMipiFrameBufferHeight|1200
gRenegadePkgTokenSpaceGuid.PcdDeviceVendor|"Unisoc"
gRenegadePkgTokenSpaceGuid.PcdDeviceProduct|"t618_tablet"
gRenegadePkgTokenSpaceGuid.PcdDeviceCodeName|"T618"
gSprdTokenSpaceGuid.PcdMipiDisplayInitialized|TRUE
gSprdTokenSpaceGuid.PcdSprdKdNetDebug|TRUE
