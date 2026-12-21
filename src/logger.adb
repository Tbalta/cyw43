with RP.Device;
with HAL; use HAL;

package body Logger is

   procedure Log (Message : String)
   is
      To_Send : constant String := Message & ASCII.CR & ASCII.LF;
      Len : UInt32 := UInt32 (To_Send'Length);
   begin
      USB_Serial.Write (RP.Device.UDC, To_Send, Len);
      USB_Stack.Poll;
      delay 0.01;
   end Log;

   procedure Put_cchar (Char : Interfaces.C.char)
   is
      use all type Interfaces.C.char;
      Len : UInt32 := 1;
      Message : String := (1 => Interfaces.C.To_Ada (Char));
   begin
      if Interfaces.C.char'Pos (Char) = 0 then
         USB_Stack.Poll;
         delay 0.01;
      else
         USB_Serial.Write (RP.Device.UDC, Message, Len);
      end if;
   end Put_cchar;

end Logger;