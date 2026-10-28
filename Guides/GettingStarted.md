# GettingStarted.md: Handoff Notes

Not part of the documentation set. This is a list of what this page would have to contain and what is missing before it can be written. Nothing here has been verified.

## Why This Page Should Exist

Every other page assumes the reader already has an editor that autocompletes, a folder to put a file in, and a way to run it. None of the three is obvious, and a reader who cannot run their first script never reaches the rest of the documentation. This is the page that has to work for someone with no tools and no Unreal experience.

It is also the page that decides whether the reader ever sees the API Reference at all. Without a language server pointed at `<game folder>/Content/Lua/Reference/`, the reader is writing blind and will conclude that the scripting layer is undocumented.

## Proposed Contents

- What to install. VS Code and the Lua Language Server extension by sumneko. The annotation syntax used everywhere in `Reference/` is that server's, so nothing autocompletes without it.
- How to open the project. The base game's `.code-workspace` file, and why opening the folder directly is not the same thing.
- Where autocompletion comes from. `Reference/` has to be on the language server's library path. State whether the workspace already does this or the reader configures it.
- Where the first file goes. `Content/Lua/Dev/` for trying things out. One sentence on the difference from the other Owners, with a link to Owners in `Basics.md`.
- How to run a script. The single most important item on the page. `Basics.md` under `Running Scripts From the Console` covers the console (`~`, `lua.do`, `lua.dofile`); the page walks through it step by step.
- Where the log is. How to open it while playing, since every following page tells the reader to check it.
- The first script, end to end. `ReportPawnClass.lua` in full, the run, and the exact line it writes to the log, so the reader can compare against what they see.
- When it does not work. The most common failures and how each one shows in the log: file in the wrong folder, path typo in `require()`, callback defined with a colon. Describe what the log says, without quoting the messages.

## Open Questions, Blocking

- Exact name and publisher of the extension, to avoid sending the reader to a lookalike.
- What the base game's workspace file, `Content/Lua/GrimWild.code-workspace`, should configure. It lists only the folder `.` and has empty `settings`.
- Whether `Reference/` is already on the library path or has to be added, and where.
- How the Dev UI runs scripts, which `Basics.md` mentions under `Owners` without describing.
- How the in-game log is opened, and whether it is the same log a player would be asked to send.

## Open Questions, Not Blocking

- Whether the mod editor in the game replaces any of these steps for a modder who never opens VS Code. If it does, this page may need two paths rather than one.
- Whether there is a template project or example mod a reader can copy rather than start empty.
- Whether the page should cover a mod's script folder, `<mod folder>/Scripts/<mod id>/`, and getting the mod to appear in the mod list, given that mods are a system separate from the Lua framework.

## Style Notes for Whoever Writes It

- The reader has no context yet, so no term from `Basics.md` can be used before it is explained. Prefer linking to `Basics.md` over restating it.
- The page is a sequence, so numbered steps rather than prose. Each step ends with something the reader can check, otherwise a mistake three steps back only surfaces at the end.
- Screenshots would carry more than paragraphs here, and this is the one page where that is true.
