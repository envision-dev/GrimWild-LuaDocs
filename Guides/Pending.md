# Pending

Text for behavior that is planned but not implemented, and facts waiting for a guide that does not exist yet. Nothing here belongs in the guides until the behavior or the guide exists.

## Time and Depth: Long Tasks

Planned: a way for scripts to show a loading screen while they run a long task. Once it exists, `Basics.md` under `Time and Depth` points to it next to the advice to spread long work across frames in `OnTick()`.

## Forking a Mod

Waiting for the guide that describes forking. Forking a mod with a new id renames the old id in its scripts, ignoring case:

- where a dot follows it and neither a letter, a digit, `_` nor a dot comes before it: `mymod.Systems.Weather` in a require path;
- where it is a whole quoted string: `"mymod"` or `'mymod'`.

Everything else keeps the old id. These cases matter:

- variables named like the id: `local mymod = {}` keeps its name, while `mymod.Count = 1` is renamed;
- the `_G` table named after the id: `_G.mymod` and `_G.mymod.X` keep the old id, so the author of the fork renames them by hand.

## Delegates Created by Scripts

Planned: a game function that creates a delegate in a script, so that scripts can broadcast their own events. It has the same methods as a `MulticastDelegate`, and its listeners belong to Modules and are removed on unload the same way. Once it exists, `Delegates.md` describes it, and `Basics.md` under `Events` points to it.

## Assets of Mods

Planned: a mod adds its own assets, and changes assets of the game and of other mods, with data files in its mod folder. Until then, a mod cannot add new kinds of world objects or new options. Once it exists, `ObjectScripts.md` and `GrimWild.md` describe it, and Built-in scripts become available to mods.

Planned with it:

- modification files that add, insert or remove single elements of a list in an asset, where now a modification file replaces the whole list;
- Added scripts declared in the data of a mod, without code in `SetupContent()`;
- undoing the changes that mods made to assets of the game when the enabled mods change.

## Changing the Enabled Mods During Play

Planned: changing the enabled mods on the Gameplay map. Now the mods window is only in the Main Menu. Once it exists, `ModLifecycle.md` under `Changing the Enabled Mods` describes it.
