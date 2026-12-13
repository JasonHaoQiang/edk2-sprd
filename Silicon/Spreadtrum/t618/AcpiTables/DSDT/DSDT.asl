/*
 * T618 AML source file
 * ACPI DSDT for Unisoc T618 (Tiger) platform
 * Based on T610/UMS512 DSDT with eMMC adaptation
 *
 * T618: 2x Cortex-A75 (2.0GHz) + 6x Cortex-A55 (1.8GHz)
 * Storage: eMMC
 * GPU: Mali-G52 MP2
 */

DefinitionBlock ("", "DSDT", 2, "SPRD", "T618", 0x00000001)
{
    Scope (\_SB)
    {
        /* Processor declarations - T618 has 8 cores: 2x A75 + 6x A55 */
        Processor (CPU0, 0x00, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Method (_CST, 0, NotSerialized)
            {
                Return (Package (0x02)
                {
                    0x01,
                    Package (0x04)
                    {
                        0x01,
                        0x01,
                        0x00000000,
                        0x00000000
                    }
                })
            }

            Method (_PSS, 0, NotSerialized)
            {
                Return (Package (0x02)
                {
                    Package (0x06)
                    {
                        0x0C,
                        0x0C,
                        0x00000000,
                        0x00000000,
                        0x00,
                        0x00
                    },
                    Package (0x06)
                    {
                        0x00,
                        0x00,
                        0x00000000,
                        0x00000000,
                        0x00,
                        0x00
                    }
                })
            }
        }

        Processor (CPU1, 0x01, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU2, 0x02, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU3, 0x03, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU4, 0x04, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU5, 0x05, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU6, 0x06, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        Processor (CPU7, 0x07, 0x01, 0x00000000)
        {
            Method (_sta, 0, NotSerialized) { Return (0x0F) }
        }

        /* eMMC storage device */
        Device (EMMC)
        {
            Name (_HID, "SPR0001")
            Name (_CID, "SPRD eMMC Controller")
            Name (_UID, 0x00)
            Name (_DDN, "eMMC Storage Controller")
            Name (_STR, Unicode("eMMC Storage Controller"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x70300000, 0x00010000)
            })
        }

        /* GPIO controller */
        Device (GPIO)
        {
            Name (_HID, "SPR0002")
            Name (_CID, "SPRD GPIO Controller")
            Name (_UID, 0x00)
            Name (_DDN, "GPIO Controller")
            Name (_STR, Unicode("GPIO Controller"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x5000C000, 0x00010000)
            })
        }

        /* I2C controller */
        Device (I2C0)
        {
            Name (_HID, "SPR0003")
            Name (_CID, "SPRD I2C Controller")
            Name (_UID, 0x00)
            Name (_DDN, "I2C Controller 0")
            Name (_STR, Unicode("I2C Controller"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x50050000, 0x00010000)
            })
        }

        /* Display controller */
        Device (DISP)
        {
            Name (_HID, "SPR0004")
            Name (_CID, "SPRD Display Controller")
            Name (_UID, 0x00)
            Name (_DDN, "Display Controller")
            Name (_STR, Unicode("Display Controller"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x14400000, 0x00040000)
            })
        }

        /* PMIC */
        Device (PMIC)
        {
            Name (_HID, "SPR0005")
            Name (_CID, "SPRD PMIC")
            Name (_UID, 0x00)
            Name (_DDN, "Power Management IC")
            Name (_STR, Unicode("PMIC"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x50150000, 0x00010000)
            })
        }

        /* UART for debug */
        Device (UART)
        {
            Name (_HID, "SPR0006")
            Name (_CID, "SPRD UART")
            Name (_UID, 0x00)
            Name (_DDN, "UART Debug Port")
            Name (_STR, Unicode("UART Debug"))

            Method (_sta, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x70100000, 0x00001000)
            })
        }
    }

    /* Power management */
    Scope (\_TZ)
    {
        ThermalZone (TZ00)
        {
            Method (_TMP, 0, NotSerialized)
            {
                Return (0x00000032)
            }
        }
    }
}
