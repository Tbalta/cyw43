--
--  Copyright (C) 2022 Jeremy Grosser <jeremy@synack.me>
--
--  SPDX-License-Identifier: BSD-3-Clause
--
with GSPI.Registers;
with HAL; use HAL;
with cyw43_h;
with Logger;

package body CYW43 is

   procedure cyw43_init (self : access cyw43_h.cyw43_t);
   pragma Import (C, cyw43_init, "cyw43_init");

   procedure cyw43_gpio_set (self : access cyw43_h.cyw43_t;
         gpio : Interfaces.Unsigned_32;
         value : Interfaces.Unsigned_32);
   pragma Import (C, cyw43_gpio_set, "cyw43_gpio_set");

   procedure Init
   is
   begin
      cyw43_init (cyw43_h.cyw43_state'Access);
   end Init;

   procedure Set_GPIO
      (GPIO : Interfaces.Unsigned_32;
       Value : Interfaces.Unsigned_32)
   is
   begin
      cyw43_gpio_set (cyw43_h.cyw43_state'Access, GPIO, Value);
   end Set_GPIO;
end CYW43;
