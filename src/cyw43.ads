--
--  Copyright (C) 2022 Jeremy Grosser <jeremy@synack.me>
--
--  SPDX-License-Identifier: BSD-3-Clause
--
with RP.GPIO;
with GSPI;
with Interfaces; use Interfaces;
with Interfaces.C;
with Cyw43_Config;
with Rp.PIO;
with Rp.DMA;
with System;

package CYW43 is

   procedure Init;
   procedure Set_GPIO
     (GPIO : Interfaces.Unsigned_32; Value : Interfaces.Unsigned_32);

   function cyw43_bluetooth_hci_write
     (buf : System.Address; len : Unsigned_32) return Interfaces.C.int;
   pragma Import (C, cyw43_bluetooth_hci_write, "cyw43_bluetooth_hci_write");

   function cyw43_bluetooth_hci_read
     (Buffer   : System.Address;
      Max_Size : Unsigned_32;
      Len      : access Unsigned_32) return Interfaces.C.int;
   pragma Import (C, cyw43_bluetooth_hci_read, "cyw43_bluetooth_hci_read");

private
   WL_REG_ON : aliased RP.GPIO.GPIO_Point :=
     (Pin => Cyw43_Config.CYW43_PIN_WL_REG_ON);
   WL_CLK    : aliased RP.GPIO.GPIO_Point :=
     (Pin => Cyw43_Config.CYW43_PIN_WL_CLK);
   WL_DATA   : aliased RP.GPIO.GPIO_Point :=
     (Pin => Cyw43_Config.CYW43_PIN_WL_DATA);
   WL_CS     : aliased RP.GPIO.GPIO_Point :=
     (Pin => Cyw43_Config.CYW43_PIN_WL_CS);

   WL_GSPI :
     aliased GSPI.GSPI_Port
               (PIO => 0,
                SM => 0,
                Offset => RP.PIO.PIO_Address (0),
                CLK => WL_CLK'Access,
                DAT => WL_DATA'Access,
                CS => WL_CS'Access,
                Channel => RP.DMA.DMA_Channel_Id (0));
end CYW43;
