-- PlainScript.lua, a complete Plain Script template.
-- A Plain Script never calls BeginModule. It runs from the first line to the last on every require and is never added
-- to the list of loaded Modules, and it has no OnConstruct, OnTick or OnDestruct.
-- Basics.md explains when to write one of these and when to write a Module instead.
-- Do not use a Plain Script as a library: every require runs it again, so each caller gets its own copy of its
-- functions and state.

LogInfo("Hello, ephemeral world!")

-- End of the file: the script has finished, and its local variables are no longer used.
-- Running the file again starts from the first line. No return is needed; require returns the value returned here,
-- and nil when nothing is returned.
