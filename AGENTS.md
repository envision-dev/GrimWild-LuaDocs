@README.md

Read README.md before any work: it holds all instructions for this repository.

## What You Can Read and What You Cannot

You can read everything in this folder yourself: the scripts of the game, the API Reference in `Reference/`, and the guides in `Guides/`. Read the guides the task needs before writing code.

You cannot see:

- the state of the running game: which objects exist, what values their fields have, what the player has done;
- the data of assets, which ships inside `.pak` files;
- what Blueprints contain: their widget trees, their fields and their logic.

## Asking the Player

When the task depends on something you cannot see, such as the values an option offers, do not guess. Give the player one line to paste into the console of the game, `lua.do` with `LogInfo()`, and ask the player to copy the answer from the log window and send it to you:

```text
lua.do LogInfo(GetPlayerPawn():GetClass():GetName())
```

`Running Scripts From the Console` in `Guides/Basics.md` covers `lua.do`. Keep the line short, and make it print everything you need in one answer.
