   local This, Super = WorldObjectScript(UTempTest_ObjectScripts_Object) {}

   function This.TestEvent()
       Super.TestEvent()
       print("bpcheck: script TestEvent")
   end

   function This.Compute(Value)
       return Super.Compute(Value) + 1
   end

   function This.Fill(Value)
       return Super.Fill(Value) * 10
   end
