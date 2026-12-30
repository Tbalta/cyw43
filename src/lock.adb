with Logger;

package body Lock is

   protected Mutex is
      entry Seize;
      procedure Release;
   private
      Free : Boolean := True;
   end Mutex;

   protected body Mutex is
      entry Seize when Free is
      begin
         Free := False;
      end Seize;

      procedure Release is
      begin
         Free := True;
      end Release;
   end Mutex;

   procedure Grab_Lock is
   begin
      -- Logger.Log ("Grabbing lock");
      Mutex.Seize;
      -- Logger.Log ("lock grabbed");
   end Grab_Lock;

   procedure Release_Lock is
   begin
      -- Logger.Log ("releasing lock");
      Mutex.Release;
   end Release_Lock;

end Lock;