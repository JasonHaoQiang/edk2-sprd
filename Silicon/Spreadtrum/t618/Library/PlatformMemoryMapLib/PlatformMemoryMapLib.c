#include <Uefi.h>
#include <Library/BaseLib.h>

/**
  Returns the virtual memory map of the platform.

  @param  MemoryMapSize    Size of MemoryMap buffer
  @param  MemoryMap        Virtual memory map
  @param  MapKey           Key for the current memory map
  @param  DescriptorSize   Size of each memory descriptor
  @param  DescriptorVersion Version of the memory descriptors

  @retval EFI_SUCCESS       The virtual memory map was returned
**/
EFI_STATUS
EFIAPI
PlatformMemoryMap (
  IN UINTN                  *MemoryMapSize,
  IN OUT EFI_MEMORY_DESCRIPTOR *MemoryMap,
  OUT UINTN                  *MapKey,
  OUT UINTN                  *DescriptorSize,
  OUT UINT32                 *DescriptorVersion
  )
{
  return EFI_SUCCESS;
}
