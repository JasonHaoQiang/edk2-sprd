/*
 * T618 ACPI DSDT source
 * Hardware addresses sourced from device tree blob (dtb_t618.dtb)
 * SoC: Unisoc UMS512/T618 (Tiger family)
 */
DefinitionBlock ("", "DSDT", 2, "SPRD", "T618", 0x00000001)
{
    Scope (\_SB)
    {
        /* 8 CPU cores: 2x Cortex-A75 + 6x Cortex-A55 */
        Processor (CPU0, 0x00, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Method (_CST, 0, NotSerialized)
            {
                Return (Package (0x02) { 0x01, Package (0x04) { 0x01, 0x01, 0x00000000, 0x00000000 } })
            }
            Method (_PSS, 0, NotSerialized)
            {
                Return (Package (0x02)
                {
                    Package (0x06) { 0x0C, 0x0C, 0x00000000, 0x00000000, 0x00, 0x00 },
                    Package (0x06) { 0x00, 0x00, 0x00000000, 0x00000000, 0x00, 0x00 }
                })
            }
        }
        Processor (CPU1, 0x01, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU2, 0x02, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU3, 0x03, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU4, 0x04, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU5, 0x05, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU6, 0x06, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }
        Processor (CPU7, 0x07, 0x01, 0x00000000) { Method (_sta, 0, NotSerialized) { Return (0x0F) } }

        /* eMMC controller - address from DTB: sdio@71400000 */
        Device (EMMC)
        {
            Name (_HID, "SPR0001")
            Name (_CID, "SPRD eMMC Controller")
            Name (_UID, 0x00)
            Name (_DDN, "eMMC Storage Controller")
            Name (_STR, Unicode("eMMC Storage Controller"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x71400000, 0x00001000) })
        }

        /* GPIO controller - address from DTB: gpio@32070000 */
        Device (GPIO)
        {
            Name (_HID, "SPR0002")
            Name (_CID, "SPRD GPIO Controller")
            Name (_UID, 0x00)
            Name (_DDN, "GPIO Controller")
            Name (_STR, Unicode("GPIO Controller"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x32070000, 0x00010000) })
        }

        /* I2C controller 0 - address from DTB: i2c@70300000 */
        Device (I2C0)
        {
            Name (_HID, "SPR0003")
            Name (_CID, "SPRD I2C Controller")
            Name (_UID, 0x00)
            Name (_DDN, "I2C Controller 0")
            Name (_STR, Unicode("I2C Controller"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x70300000, 0x00000100) })
        }

        /* Display controller - address from DTB: dpu@20300000 */
        Device (DISP)
        {
            Name (_HID, "SPR0004")
            Name (_CID, "SPRD Display Controller")
            Name (_UID, 0x00)
            Name (_DDN, "Display Controller")
            Name (_STR, Unicode("Display Controller"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x20300000, 0x00001000) })
        }

        /* PMIC - sc2730 on SPI from DTB */
        Device (PMIC)
        {
            Name (_HID, "SPR0005")
            Name (_CID, "SPRD PMIC SC2730")
            Name (_UID, 0x00)
            Name (_DDN, "Power Management IC")
            Name (_STR, Unicode("PMIC SC2730"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x32100000, 0x00100000) })
        }

        /* UART debug port - address from DTB: serial@70100000 */
        Device (UART)
        {
            Name (_HID, "SPR0006")
            Name (_CID, "SPRD UART")
            Name (_UID, 0x00)
            Name (_DDN, "UART Debug Port")
            Name (_STR, Unicode("UART Debug"))
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
            Name (_CRS, ResourceTemplate () { Memory32Fixed (ReadWrite, 0x70100000, 0x00000100) })
        }
    }

    Scope (\_TZ)
    {
        ThermalZone (TZ00)
        {
            Method (_TMP, 0, NotSerialized) { Return (0x00000032) }
        }
    }
}
