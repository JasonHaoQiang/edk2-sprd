#include <PiPei.h>
#include <Library/DebugLib.h>

/**
  Pre-PEI platform initialization.

  @retval EFI_SUCCESS   Pre-PEI initialization successful
**/
EFI_STATUS
EFIAPI
PlatformPrePiInitialize (
  VOID
  )
{
  return EFI_SUCCESS;
}
