#include <Uefi.h>
#include <Library/UefiDriverEntryPoint.h>
#include <Protocol/Clock.h>

EFI_STATUS
EFIAPI
SprdClockDxeInitialize (
  IN EFI_HANDLE        ImageHandle,
  IN EFI_SYSTEM_TABLE  *SystemTable
  )
{
  return EFI_SUCCESS;
}
