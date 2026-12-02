-- WorldObjectScript.lua, a complete script template for a world object.
-- The first line is required: it declares the script and names the C++ class it is written for.
-- The file runs once for every object the script is given to, from the first line to the last, and each run has its
-- own This and its own local variables. The script lives exactly as long as its object.
-- Every hook below is optional. A hook replaces the implementation closer to the start of the chain; call Super to
-- keep that implementation running.

local This, Super = WorldObjectScript(UWorldObject) {}

---Runs right after the object has been created, before it is attached.
--function This.PostCreate()
--    Super.PostCreate()
--end

---Runs once the object is fully initialized.
--function This.BeginPlay()
--    Super.BeginPlay()
--end

---Runs once per game tick while ticking is enabled with This.GetObject():SetGameTickEnabled(true).
--function This.GameTick()
--    Super.GameTick()
--end

---Runs before the object is destroyed, while its children are still valid.
--function This.PreDestroy()
--    Super.PreDestroy()
--end

---Decides whether ObjectToAttach may be attached to this object in the slot AttachmentId.
--function This.CanAttachObject(AttachmentId, ObjectToAttach, AttachmentFlags)
--    return Super.CanAttachObject(AttachmentId, ObjectToAttach, AttachmentFlags)
--end