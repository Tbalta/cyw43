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

   --  Delays : RP.Timer.Interrupts.Delays;
--    State  : aliased cyw43_h.cyw43_t;
   procedure Init
   is
      procedure cyw43_init
            (self : access cyw43_h.cyw43_t)
         with Import, Convention => C, External_Name => "cyw43_init";
   begin
      Logger.Log ("CYWINT");
      Logger.Log ("initted:" & cyw43_h.cyw43_state.initted'Image);
      cyw43_init (cyw43_h.cyw43_state'Access);
      Logger.Log ("initted:" & cyw43_h.cyw43_state.initted'Image);
      Logger.Log ("DRVInited");
   end Init;

   procedure Set_GPIO
      (GPIO : Interfaces.Unsigned_32;
       Value : Interfaces.Unsigned_32)
   is
      procedure cyw43_gpio_set
         (self : access cyw43_h.cyw43_t;
          gpio : Interfaces.Unsigned_32;
          value : Interfaces.Unsigned_32)
         with Import, Convention => C, External_Name => "cyw43_gpio_set";
   begin
      Logger.Log ("Setting GPIO" & GPIO'Image & " to" & Value'Image);
      Logger.Log("Initialized:" & cyw43_h.cyw43_state.initted'Image);
      Logger.Log ("State:" & cyw43_h.cyw43_state'Address'Image);
      cyw43_gpio_set (cyw43_h.cyw43_state'Access, GPIO, Value);
   end Set_GPIO;

   procedure Initialize
      (This : in out Device)
   is
      use GSPI.Registers;
      Cmd  : GSPI.Registers.Command;
      Data : UInt32_Array (1 .. 1);
   begin
      This.Port.Initialize;
      This.REG_ON.Configure (RP.GPIO.Output, RP.GPIO.Pull_Up);
      This.REG_ON.Clear;

      -- if not Delays.Enabled then
      --    Delays.Enable;
      -- end if;

      --  19.1.2 Control Signal Timing Diagrams (Two 32.768 KHz cycles, >=6.1ms)
      -- Delays.Delay_Milliseconds (7);
      delay 0.007;
      This.REG_ON.Set;

      --  4.2.3 Boot-Up Sequence

      Logger.Log ("Boot UP Sequence");
      declare
         use GSPI.Registers;

         REG_BUS_CONTROL : constant := 16#0000#;   --  not defined in gspi-registers.ads yet
         Bus_Ctl         : constant UInt32 := 16#0002_04B3#;
         Cmd             : constant Command :=
            (Write, Incremental_Address, 0, REG_BUS_CONTROL, 4);
      begin
         --  Still in 16-bit mode: Transmit halfword-swaps both words
         This.Port.Write (To_UInt32 (Cmd), (1 => Bus_Ctl));
      end;
      --  Delays.Delay_Milliseconds (50);
      delay 0.05;
      Cmd := (Read, Incremental_Address, 0, REG_TEST_RO, 4);
      loop
         This.Port.Read (To_UInt32 (Cmd), Data);
         Logger.Log("Data (1)" & Data (1)'Image);
         exit when Data (1) = 16#FEED_BEAD#;
         --  Delays.Delay_Milliseconds (15);
         delay 0.015;
      end loop;

      Logger.Log ("Testing readback");
      loop
         Cmd := (Write, Incremental_Address, 0, REG_TEST_RW, 4);
         Data (1) := 16#CAFE_F00D#;
         This.Port.Write (To_UInt32 (Cmd), Data);
         Cmd.C := Read;
         Data (1) := 0;
         This.Port.Read (To_UInt32 (Cmd), Data);
         exit when Data (1) = 16#CAFE_F00D#;
      end loop;

      --  Send Wake_Up WLAN command
      --  Wait 15ms
      --  Configure the PLL registers
      --  Send firmware blob

      declare
         procedure cyw43_init
            (self : access cyw43_h.cyw43_t)
         with Import, Convention => C, External_Name => "cyw43_init";
      begin
         cyw43_init (cyw43_h.cyw43_state'Access);
      end;
      Logger.Log ("DRVInited");
   end Initialize;

end CYW43;
