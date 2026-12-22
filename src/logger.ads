with System;
with Interfaces;     use Interfaces;
with Interfaces.C; use Interfaces.C;

package Logger
is
   pragma Elaborate_Body;

   type Print_Function is access procedure (Message : String);
   procedure Set_Printer (PF : not null Print_Function);


   procedure Log (Message : String);

private
   procedure Print_Char_Array (Lenght : size_t; Message : System.Address)
      with Export, Convention => C, External_Name => "print_char_array";
end Logger;