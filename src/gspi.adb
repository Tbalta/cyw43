--
--  Copyright (C) 2022 Jeremy Grosser <jeremy@synack.me>
--
--  SPDX-License-Identifier: BSD-3-Clause
--
with Logger;
with RP.PIO.Encoding; use RP.PIO.Encoding;
with GSPI_PIO;
with HAL;             use HAL;

package body GSPI is

   procedure Initialize (This : in out GSPI_Port) is
      use RP.PIO;
   begin
      This.CS.Configure (RP.GPIO.Output, RP.GPIO.Pull_Both);
      This.CS.Set;

      This.Config := Default_SM_Config;
      Set_Out_Pins (This.Config, This.DAT.Pin, 1);
      Set_Set_Pins (This.Config, This.DAT.Pin, 1);
      Set_In_Pins (This.Config, This.DAT.Pin);
      Set_Sideset
        (This.Config, Bit_Count => 1, Optional => False, Pindirs => False);
      Set_Sideset_Pins (This.Config, This.CLK.Pin);
      Set_In_Shift
        (This.Config,
         Shift_Right    => False,
         Autopush       => True,
         Push_Threshold => 32);
      Set_Out_Shift
        (This.Config,
         Shift_Right    => False,
         Autopull       => True,
         Pull_Threshold => 32);
      Set_Clock_Frequency (This.Config, 20_000_000);

      Enable (This.PIO);
      This.Transmit_Offset := This.Offset;
      This.Receive_Offset :=
        This.Offset + GSPI_PIO.Gspi_Transmit_Program_Instructions'Length;
      Load
        (This.PIO,
         GSPI_PIO.Gspi_Transmit_Program_Instructions,
         This.Transmit_Offset);
      Load
        (This.PIO,
         GSPI_PIO.Gspi_Receive_Program_Instructions,
         This.Receive_Offset);

      This.DAT.Configure
        (RP.GPIO.Output, RP.GPIO.Pull_Both, GPIO_Function (This.PIO));
      This.CLK.Configure
        (RP.GPIO.Output, RP.GPIO.Pull_Both, GPIO_Function (This.PIO));
   end Initialize;

   procedure Write
     (This : in out GSPI_Port; Command : UInt32; Data : UInt32_Array)
   is
      Status : UInt32_Array (1 .. 1);
   begin
      This.CS.Clear;
      This.Transmit (UInt32_Array'(1 => Command));
      This.Transmit (Data);
      This.Receive (Status);
      This.CS.Set;
   end Write;

   procedure Transmit (This : in out GSPI_Port; Data : UInt32_Array) is
      use RP.PIO;
   begin
      if This.State /= Transmitting then
         RP.PIO.Set_Wrap
           (This.Config,
            Wrap_Target =>
              This.Transmit_Offset + GSPI_PIO.Gspi_Transmit_Wrap_Target,
            Wrap        => This.Transmit_Offset + GSPI_PIO.Gspi_Transmit_Wrap);
         SM_Initialize (This.PIO, This.SM, This.Transmit_Offset, This.Config);

         --  Todo:â¯Dat configuration needed ?
         This.DAT.Configure
           (RP.GPIO.Output,
            RP.GPIO.Pull_Down,
            RP.PIO.GPIO_Function (This.PIO));
         Set_Pin_Direction (This.PIO, This.SM, This.CLK.Pin, RP.PIO.Output);
         Set_Pin_Direction (This.PIO, This.SM, This.DAT.Pin, RP.PIO.Output);
         Execute
           (This.PIO,
            This.SM,
            Encode (SET'(Destination => Y, Data => UInt5 (31), others => <>)));
         Ack_SM_IRQ (This.PIO, 0);
         Set_Enabled (This.PIO, This.SM, True);
      end if;

      for D of Data loop
         Ack_SM_IRQ (This.PIO, 0);
         Put (This.PIO, This.SM, D);
      end loop;

      while not SM_IRQ_Status (This.PIO, 0) loop
         null;
      end loop;
   end Transmit;

   procedure Receive (This : in out GSPI_Port; Data : out UInt32_Array) is
      D : UInt32;
      use RP.PIO;
   begin
      if This.State /= Receiving then
         Set_Enabled (This.PIO, This.SM, False);
         RP.PIO.Set_Wrap
           (This.Config,
            Wrap_Target =>
              This.Receive_Offset + GSPI_PIO.Gspi_Receive_Wrap_Target,
            Wrap        => This.Receive_Offset + GSPI_PIO.Gspi_Receive_Wrap);
         SM_Initialize (This.PIO, This.SM, This.Receive_Offset, This.Config);
         --  Todo:â¯Dat configuration needed ?
         This.DAT.Configure
           (RP.GPIO.Input, RP.GPIO.Pull_Down, RP.PIO.GPIO_Function (This.PIO));
         Set_Pin_Direction (This.PIO, This.SM, This.CLK.Pin, RP.PIO.Output);
         Set_Pin_Direction (This.PIO, This.SM, This.DAT.Pin, RP.PIO.Input);
         Execute
           (This.PIO,
            This.SM,
            Encode (SET'(Destination => Y, Data => UInt5 (31), others => <>)));
         Ack_SM_IRQ (This.PIO, 0);
         Set_Enabled (This.PIO, This.SM, True);

      end if;

      for I in Data'Range loop
         Get (This.PIO, This.SM, D);
         Data (I) := D;
         while not SM_IRQ_Status (This.PIO, 0) loop
            null;
         end loop;

         if I /= Data'Last then
            Ack_SM_IRQ (This.PIO, 0);
         end if;
      end loop;
   end Receive;

   --  Figure 14. gSPI Signal Timing with Status
   procedure Read
     (This : in out GSPI_Port; Command : UInt32; Data : out UInt32_Array)
   is
      Status : UInt32_Array (1 .. 1);
   begin
      This.CS.Clear;
      This.Transmit ((1 => Command));

      This.CS.Set;

      -- delay 0.015;

      This.CS.Clear;

      This.Receive (Data);

      --  Todo: Status needed?
      This.Receive (Status);
      This.CS.Set;
   end Read;
end GSPI;
