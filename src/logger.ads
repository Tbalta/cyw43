with USB.Device.Serial;
with USB.Device;
with USB;
with Interfaces; use Interfaces;
with Interfaces.C;

package Logger
is
   pragma Elaborate_Body;
   procedure Put_cchar (char : Interfaces.C.char);
   pragma Export (C, Put_cchar, "put_cchar");
   procedure Log (Message : String);
   -- type Log_Function is access procedure (Message : String);
   -- procedure Init (L : not null access procedure (Message : String));
   USB_Serial : aliased USB.Device.Serial.Default_Serial_Class
      (TX_Buffer_Size => 64,
       RX_Buffer_Size => 64);
   USB_Stack         : USB.Device.USB_Device_Stack (Max_Classes => 1);
end Logger;