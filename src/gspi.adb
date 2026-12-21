--
--  Copyright (C) 2022 Jeremy Grosser <jeremy@synack.me>
--
--  SPDX-License-Identifier: BSD-3-Clause
--
with Logger;
with RP.PIO.Encoding; use RP.PIO.Encoding;
with GSPI_PIO;
with HAL;   use HAL;
package body GSPI is

   procedure Initialize
      (This : in out GSPI_Port)
   is
      use RP.PIO;
   begin
      This.CS.Configure (RP.GPIO.Output, RP.GPIO.Pull_Both);
      This.CS.Set;

      This.Config := Default_SM_Config;
      Set_Out_Pins (This.Config, This.DAT.Pin, 1);
      Set_Set_Pins (This.Config, This.DAT.Pin, 1);
      Set_In_Pins (This.Config, This.DAT.Pin);
      Set_Sideset (This.Config,
         Bit_Count => 1,
         Optional  => False,
         Pindirs   => False);
      Set_Sideset_Pins (This.Config, This.CLK.Pin);
      Set_In_Shift (This.Config,
         Shift_Right    => False,
         Autopush       => True,
         Push_Threshold => 32);
      Set_Out_Shift (This.Config,
         Shift_Right    => False,
         Autopull       => True,
         Pull_Threshold => 32);
      Set_Clock_Frequency (This.Config, 20_000_000);

      Enable (This.PIO);
      This.Transmit_Offset := This.Offset;
      This.Receive_Offset := This.Offset + GSPI_PIO.Gspi_Transmit_Program_Instructions'Length;
      Load (This.PIO, GSPI_PIO.Gspi_Transmit_Program_Instructions, This.Transmit_Offset);
      Load (This.PIO, GSPI_PIO.Gspi_Receive_Program_Instructions, This.Receive_Offset);

      This.DAT.Configure (RP.GPIO.Output, RP.GPIO.Pull_Both, GPIO_Function (This.PIO));
      This.CLK.Configure (RP.GPIO.Output, RP.GPIO.Pull_Both, GPIO_Function (This.PIO));
   end Initialize;

   procedure Write_Raw (
      This    : in out GSPI_Port;
      Data    : UInt32_Array
   )
   is
      Status : UInt32_Array (1 .. 1);
   begin
      This.CS.Clear;
      This.Transmit (Data);
      This.Receive (Status);
      This.CS.Set;
   end Write_Raw;

   procedure Write
      (This    : in out GSPI_Port;
       Command : UInt32;
       Data    : UInt32_Array)
   is
      Status : UInt32_Array (1 .. 1);
   begin
      This.CS.Clear;
      This.Transmit (UInt32_Array'(1 => Command));
      This.Transmit (Data);
      This.Receive (Status);
      This.CS.Set;
   end Write;

   -- Figure 13. gSPI Signal Timing Without Status for timing
   procedure Read
      (This    : in out GSPI_Port;
      Command : UInt32;
      Data    : out UInt32_Array)
   is
      Status : UInt32_Array (1 .. 1);
   begin
      This.CS.Clear;
      This.Transmit (UInt32_Array'(1 => Command));

      This.Receive (Data);
      This.Receive (Status);
      This.CS.Set;
   end Read;

   procedure Transmit
      (This : in out GSPI_Port;
       Data : UInt32_Array)
   is
      use RP.PIO;
   begin
      if This.State /= Transmitting then
         RP.PIO.Set_Wrap (This.Config,
            Wrap_Target => This.Transmit_Offset + GSPI_PIO.Gspi_Transmit_Wrap_Target,
            Wrap        => This.Transmit_Offset + GSPI_PIO.Gspi_Transmit_Wrap);
         SM_Initialize (This.PIO, This.SM, This.Transmit_Offset, This.Config);
         Set_Pin_Direction (This.PIO, This.SM, This.CLK.Pin, RP.PIO.Output);
         Set_Pin_Direction (This.PIO, This.SM, This.DAT.Pin, RP.PIO.Output);
         Execute (This.PIO, This.SM, Encode (SET'(Destination => Y, Data => UInt5 (31), others => <>)));
         Ack_SM_IRQ (This.PIO, 0);
         Set_Enabled (This.PIO, This.SM, True);
      end if;

      for D of Data loop
         Ack_SM_IRQ (This.PIO, 0);
         Put (This.PIO, This.SM, Swap_32 (D));
      end loop;

      while not SM_IRQ_Status (This.PIO, 0) loop
         null;
      end loop;
   end Transmit;

   procedure Receive
      (This : in out GSPI_Port;
       Data : out UInt32_Array)
   is
      D : UInt32;
      use RP.PIO;
   begin
      if This.State /= Receiving then
         Set_Enabled (This.PIO, This.SM, False);
         RP.PIO.Set_Wrap (This.Config,
            Wrap_Target => This.Receive_Offset + GSPI_PIO.Gspi_Receive_Wrap_Target,
            Wrap        => This.Receive_Offset + GSPI_PIO.Gspi_Receive_Wrap);
         SM_Initialize (This.PIO, This.SM, This.Receive_Offset, This.Config);
         Set_Pin_Direction (This.PIO, This.SM, This.CLK.Pin, RP.PIO.Output);
         Set_Pin_Direction (This.PIO, This.SM, This.DAT.Pin, RP.PIO.Input);
         Execute (This.PIO, This.SM, Encode (SET'(Destination => Y, Data => UInt5 (31), others => <>)));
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


   procedure Duplex_Transmit (
      This     : in out GSPI_Port;
      TX_Data  : UInt32_Array;
      RX_Data : out UInt32_Array)
   is
      use RP.PIO;
   begin
      -- FIRST POC: TX_Data /= null, and RX_Data /= null
      Set_Enabled (This.PIO, This.SM, False);
      -- TODO: Set_Wrap
      -- TODO: Clears FIFO
      -- Set DAT (PIN 24) as OUTPUT
      -- pio restart

      -- Loading of X (number of bit to send)
         --  Load TX_Data'Lenght - 1 to TX FIFO
         --  Out TX FIFO to X
      
      -- Loading of Y (number of bit to read)
         --  Load RX_Data'Lenght - 1 to TX FIFO
         --  Out RX FIFO to Y

      -- LOAD PIO PC to first inst

      -- Clear both DMA
      -- Setup DMA memory -> TX FIFO
         -- Copy 
   end Duplex_Transmit;

   function Swap16 (X : UInt32) return UInt32 is
      (Shift_Right (X, 16) or Shift_Left (X, 16));
   function Bswap_32 (X : UInt32) return UInt32 is
  (Shift_Right (X and 16#FF00_0000#, 24) or
   Shift_Right (X and 16#00FF_0000#,  8) or
   Shift_Left  (X and 16#0000_FF00#,  8) or
   Shift_Left  (X and 16#0000_00FF#, 24));

   procedure Read_Hybrid_B
   (This    : in out GSPI_Port;
    Command : UInt32;
    Result  : out UInt32)
   is
      Sink : Natural := 0 with Volatile;
      procedure Spin is
      begin
         for I in 1 .. 100 loop
            Sink := Sink + 1;
         end loop;
      end Spin;

      Word : constant UInt32 := Bswap_32 (Command);
      Data : UInt32_Array (1 .. 1);
   begin
      This.CS.Configure (RP.GPIO.Output, RP.GPIO.Pull_Up);
      This.CS.Set;
      This.CLK.Configure (RP.GPIO.Output, RP.GPIO.Pull_Up);
      This.CLK.Clear;
      This.DAT.Configure (RP.GPIO.Output, RP.GPIO.Floating);
      This.DAT.Clear;
      This.CS.Clear;
      delay 0.01;

      for I in reverse 0 .. 31 loop                            --  CPU sends the command
         if (Shift_Right (Word, I) and 1) = 1 then
            This.DAT.Set;
         else
            This.DAT.Clear;
         end if;
         Spin;
         This.CLK.Set;
         Spin;
         This.CLK.Clear;
      end loop;

      -- --  hand both pins to the PIO and run only the receive program
      -- Result := 0;
      --  Release the line and read 32 bits
      -- This.DAT.Configure (RP.GPIO.Input, RP.GPIO.Pull_Down);
      -- for I in 1 .. 32 loop
      --    Spin;
      --    --  Sample BEFORE the rising edge (end of the low phase)
      --    Result := Shift_Left (Result, 1) or (if This.DAT.Get then 1 else 0);
      --    This.CLK.Set;
      --    Spin;
      --    This.CLK.Clear;
      -- end loop;
      This.DAT.Configure (RP.GPIO.Input, RP.GPIO.Pull_Down,
                       RP.PIO.GPIO_Function (This.PIO));
      This.CLK.Configure (RP.GPIO.Output, RP.GPIO.Floating,
                       RP.PIO.GPIO_Function (This.PIO));
      This.Receive (Data);

      This.CS.Set;
      Result := Bswap_32 (Data (1));
   end Read_Hybrid_B;

   function Swap_32 (X : UInt32) return UInt32
   is ((Shift_Right (X, 16) or Shift_Left (X, 16)));

end GSPI;
