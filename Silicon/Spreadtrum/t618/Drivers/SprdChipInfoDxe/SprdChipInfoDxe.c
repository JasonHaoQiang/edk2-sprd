#include <Uefi.h>
#include <Library/UefiDriverEntryPoint.h>
#include <Protocol/ChipInfo.h>

EFI_STATUS
EFIAPI
SprdChipInfoDxeEntryPoint (
  IN EFI_HANDLE        ImageHandle,
  IN EFI_SYSTEM_TABLE  *SystemTable
  )
{
  return EFI_SUCCESS;
}
