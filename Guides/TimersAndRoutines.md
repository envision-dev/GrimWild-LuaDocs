# Timers and Routines

How to run code later: once after a delay, repeatedly, or as a sequence of steps with pauses between them. `Basics.md` introduces `SetTimer()`, `Routine()` and `Wait()` and lists their arguments; this page covers how they behave.

## Which One To Use

| Task | Use |
| --- | --- |
| call one function after a delay | `SetTimer(Seconds, Function)` |
| call one function at a fixed interval | `SetTimer(Seconds, Function, true)` |
| run several steps with pauses between them | `Routine()` with `Wait()` |

## How Time Is Counted

`Seconds` counts real time, from the system clock. Pausing the game or changing the game speed does not affect it, so two seconds are always two seconds.

The game checks timers once per frame. That has three consequences:

| Situation | What happens |
| --- | --- |
| any timer | it fires on the first frame after its deadline, so always slightly late |
| `SetTimer(0, Function)` | the function runs on the next frame, not the current one |
| a repeating timer with an interval shorter than a frame | it fires once per frame and does not catch up |

For example, an interval of 0.01 seconds over 3 seconds at 60 frames per second gives 180 calls, not 300.

Timers whose deadlines fall on the same frame fire in deadline order, and in the order they were created when the deadlines are equal.

A negative number of seconds raises an error.

Timers and routines continue across a move between the main menu and a game level. A deadline that passed while the level was loading fires on the first frame afterwards.

## Timers

### Stopping and Restarting

`Handle:Cancel()` stops a timer. It is safe to call without checking first; a timer that has already fired or been cancelled is left as it is. `Handle:IsPending()` reports whether the timer is still scheduled.

There is no timer that restarts itself when triggered again. Cancel the old timer and start a new one instead. For example, a Module that writes one line two seconds after the last change of game speed, however many changes come before that:

```lua
-- SpeedLogger.lua, a complete Module, in Content/Lua/Dev/

local This = BeginModule {}

local PendingLog = nil

local function LogSpeed()
    LogInfo("Game speed settled at " .. GetGameWorld():GetGameSpeed())
end

local function OnSpeedChanged(NewTimeSpeed)
    if PendingLog then
        PendingLog:Cancel()
    end
    PendingLog = SetTimer(2, LogSpeed)
end

function This:OnConstruct()
    GetGameWorld().OnGameSpeedChanged:Add(OnSpeedChanged)
end

return This
```

### Errors in a Timer

An error in a timer's function is written to the log, and the timer keeps running. A repeating timer whose function always fails writes an error on every interval until it is cancelled.

## Routines

`Routine(Function)` starts the function immediately: everything before its first `Wait()` has already run by the time `Routine()` returns. `Wait(Seconds)` pauses it and continues it once the delay has passed, with its local variables, loop counters and the functions it was called from all intact.

A routine reads as straight-line code, where timers need one callback inside another. Compare the same three steps written with timers:

```lua
LogInfo("Step 1")
SetTimer(1, function()
    LogInfo("Step 2")
    SetTimer(1, function()
        LogInfo("Step 3")
    end)
end)
```

And as a routine:

```lua
Routine(function()
    LogInfo("Step 1")
    Wait(1)
    LogInfo("Step 2")
    Wait(1)
    LogInfo("Step 3")
end)
```

`Routine()` returns a `TimerHandle`. `Cancel()` on it ends the routine, and a routine cancelled while it waits never continues. An error inside a routine also ends it.

### Where Wait() Works

`Wait()` works only inside a function passed to `Routine()`, and in the Lua functions that function calls. Anywhere else, including directly in `OnTick()`, in `OnConstruct()`, in a listener or in code run with `lua.do`, it raises an error.

`Routine()` itself can be started from anywhere. For example, a listener that starts a sequence:

```lua
local function OnSpeedChanged(NewTimeSpeed)
    Routine(function()
        LogInfo("Speed changed to " .. NewTimeSpeed)
        Wait(5)
        LogInfo("Five seconds at the new speed")
    end)
end

GetGameWorld().OnGameSpeedChanged:Add(OnSpeedChanged)
```

`Wait()` also raises an error when a C++ function sits between it and the routine: for example, when the routine calls a C++ function that broadcasts a delegate, and a listener of that delegate calls `Wait()`. This is rare.

### The World Changes During a Wait

A variable keeps its value across a `Wait()`; the `UObject` it refers to may not survive it. Check every `UObject` again after a `Wait()` before using it. The same applies in the function of a repeating timer.

```lua
Routine(function()
    local PlayerPawn = GetPlayerPawn()
    Wait(10)

    -- The player may have left the level during the wait
    if PlayerPawn:IsValid() then
        PlayerPawn:SetCurrentZoom(0.5)
    end
end)
```

## Who Owns Them

A timer or a routine belongs to the Module where its function is written, the same way a listener does. `ScriptLifecycle.md` covers the rule under `Who Owns a Listener, a Timer or a Routine`.

Unloading or reloading a Module cancels all its timers and ends all its routines, including those in the middle of a `Wait()`. `OnDestruct()` does not need to cancel them.

A Plain Script has no Module, so its timers and routines belong to its Owner:

| Started by a Plain Script | Lasts |
| --- | --- |
| a timer that fires once | until it fires |
| a routine | until its function returns, however long its waits are |
| a repeating timer | until its Owner is unloaded; for a Dev script, until the end of the session |

The handle that would cancel such a repeating timer is no longer reachable once the Plain Script has finished. A forgotten listener costs nothing until something broadcasts; a forgotten repeating timer runs on its own. Therefore, start repeating timers from Modules.

Requiring a Plain Script several times starts its timers and routines that many times, each set independent of the others.

## Latent Engine Functions

Engine functions that wait before they finish, such as `UKismetSystemLibrary.Delay`, cannot be called from a script and raise an error. They belong to the level, while a Script outlives a change of level, so nothing would own the wait. Use a timer or a routine instead.

## The Console

Two console commands work on every timer and routine in the game:

| Command | What it does |
| --- | --- |
| `lua.timers` | lists every pending timer and routine |
| `lua.timers.cancelall` | cancels every timer and ends every routine |

`lua.timers.cancelall` is the way to stop a repeating timer started from the console or from a Plain Script.

## See Also

- `Basics.md`: the arguments of `SetTimer()` and the `TimerHandle` methods.
- `ScriptLifecycle.md`: which Module owns a timer, and what unloading removes.
- `Delegates.md`: listeners, which follow the same ownership rule.
