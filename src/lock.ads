package lock is
   
   procedure Grab_Lock;
   pragma Export (C, Grab_Lock, "spinlock_lock");
   procedure Release_Lock;
   pragma Export (C, Release_Lock, "spinlock_unlock");

private

   
end lock;