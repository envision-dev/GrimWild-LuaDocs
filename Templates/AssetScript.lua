-- AssetScript.lua, a complete script template for an asset.
-- The first line is required: it declares the script and names the C++ class it is written for.
-- The file runs once for every asset the script is given to, each time the asset loads, before PostDataLoad, and
-- each run has its own This and its own local variables. The script lives until the asset unloads.
-- Every hook below is optional. A hook replaces the implementation closer to the start of the chain; call Super to
-- keep that implementation running.

local This, Super = AssetScript(UGAssetBase) {}

---Runs once the asset's data and the modification files of the mods are applied. The asset prepares itself here.
--function This.PostDataLoad()
--    Super.PostDataLoad()
--end

---Runs after other code has had its chance to edit the asset. Compute what depends on its final data here.
--function This.LoadComplete()
--    Super.LoadComplete()
--end

---Runs before the asset unloads.
--function This.PreUnload()
--    Super.PreUnload()
--end