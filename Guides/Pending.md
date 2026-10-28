# Pending

Text for behavior that is planned but not implemented, and facts waiting for a guide that does not exist yet. Nothing here belongs in the guides until the behavior or the guide exists.

## Time and Depth: Long Tasks

Planned: a way for scripts to show a loading screen while they run a long task. Once it exists, `Basics.md` under `Time and Depth` points to it next to the advice to spread long work across frames in `OnTick()`.

## Debugging Mods

Planned: the tools for debugging mods come from Game scripts, not from Dev scripts. Dev scripts exist for debugging the base game and may change between game versions. Once the tools exist, the mod guide describes them, and `Basics.md` under `Requiring Another Owner's Scripts` points to them.

## Forking a Mod

Waiting for the guide that describes forking. Forking a mod with a new id renames the old id in its scripts, ignoring case:

- where a dot follows it and neither a letter, a digit, `_` nor a dot comes before it: `mymod.Systems.Weather` in a require path;
- where it is a whole quoted string: `"mymod"` or `'mymod'`.

Everything else keeps the old id, and the game writes a warning with the file and line for each remaining mention of the id as a whole word. These cases matter:

- variables named like the id: `local mymod = {}` keeps its name, while `mymod.Count = 1` is renamed;
- the `_G` table named after the id: `_G.mymod` and `_G.mymod.X` keep the old id, so the author of the fork renames them by hand.

## Delegates Created by Scripts

Planned: a game function that creates a delegate in a script, so that scripts can broadcast their own events. It has the same methods as a `MulticastDelegate`, and its listeners belong to Modules and are removed on unload the same way. Once it exists, `Delegates.md` describes it, and `Basics.md` under `Events` points to it.
