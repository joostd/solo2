/* nRF52840 layout with Nordic MBR + Open Bootloader (see src/flash.rs):
 *   0x00000..0x01000  MBR
 *   0x01000..0xA4000  app
 *   0xA4000..0xF4000  littlefs2 (FILESYSTEM_BASE)
 *   0xF4000..0x100000 bootloader, MBR params, bootloader settings
 * RAM starts at 0x20000008: the MBR keeps its interrupt-forwarding slot in
 * the first 8 bytes.
 */
MEMORY
{
  FLASH : ORIGIN = 0x00001000, LENGTH = 0x000A3000
  RAM   : ORIGIN = 0x20000008, LENGTH = 0x0003FFF8
}
