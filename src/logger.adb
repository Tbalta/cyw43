with RP.Device;
with HAL; use HAL;
with System;
with Interfaces.C;   use Interfaces.C;
package body Logger is
   Printer : Print_Function := null;

   procedure Set_Printer (PF : not null Print_Function)
   is
   begin
      Printer := PF;
   end Set_Printer;

   procedure Log (Message : String)
   is
      To_Send : constant String := Message & ASCII.CR & ASCII.LF;
   begin
      if Printer /= null then
         Printer (To_Send);
      end if;
   end Log;

   procedure Print_Char_Array (Lenght : size_t; Message : System.Address)
   is
      C_Array : constant Interfaces.C.char_array (1 .. Lenght)
         with Import, Address => Message;
   begin      
      if Printer /= null then
         Printer (To_Ada (C_Array, Trim_Nul => False));
      end if;
   end Print_Char_Array;
end Logger;