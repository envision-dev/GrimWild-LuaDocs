# Timers and Routines

Timers and routines run code later: once after a delay, repeatedly, or as a sequence of steps with pauses between them. `Basics.md` introduces `SetTimer()`, `Routine()` and `Wait()` and lists their arguments. This guide covers how they behave.

## Which One To Use

| Task | Use |
| --- | --- |
| call one function after a delay | `SetTimer(Seconds, Function)` |
| call one function at a fixed interval | `SetTimer(Seconds, Function, true)` |
| run several steps with pauses between them | `Routine()` with `Wait()` |

## How Time Is Counted

`Seconds` counts real time, from the system clock. Pausing the game or changing the game speed does not affect it, so two seconds are always two seconds.

The game checks timers once per frame. Because of that:

| Situation | What happens |
| --- | --- |
| any timer | it calls its function on the first frame after its deadline, so always slightly late |
| `SetTimer(0, Function)` | the function runs on the next frame, not the current one |
| a repeating timer with an interval shorter than a frame | it calls its function once per frame and does not catch up |

For example, an interval of 0.01 seconds over 3 seconds at 60 frames per second gives 180 calls, not 300.

Timers whose deadlines fall on the same frame call their functions in deadline order, and in creation order when the deadlines are equal.

A negative number of seconds raises an error.

Timers and routines continue when the player moves between the Main Menu and the Gameplay map. A timer whose deadline passed while the map was loading calls its function on the first frame afterwards.

## Timers

### Stopping and Restarting

`Handle:Cancel()` stops a timer. It needs no check first: if the timer is no longer running, the call does nothing. `Handle:IsPending()` reports whether the timer is still scheduled.

There is no way to restart a timer: cancel it and start a new one. For example, a Module that writes one line two seconds after the last change of game speed, however many changes come before that:

```lua
-- Content/Lua/Game/Examples/SpeedLogger.lua (example)

local This = Module {}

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

---@param WorldType EGameWorldType
function This.OnEnterWorld(WorldType)
    GetGameWorld().OnGameSpeedChanged:Add(OnSpeedChanged)
end

return This
```

### Errors in a Timer

An error in the function of a timer ends that call, and the timer keeps running. A repeating timer whose function always fails raises the error on every interval until it is cancelled.

## Routines

`Routine(Function)` starts the function immediately: everything before its first `Wait()` has already run by the time `Routine()` returns. `Wait(Seconds)` pauses it and continues it once the delay has passed. Local variables, loop counters and the chain of calls that led to `Wait()` keep their state across the pause.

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

`Wait()` works only inside a function passed to `Routine()`, and in the Lua functions that function calls. Anywhere else, including directly in `OnTick()`, in `OnLoad()`, in a listener or in code run with `lua.do`, it raises an error.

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

`Wait()` also raises an error when a C++ function is between it and the routine in the chain of calls: for example, when the routine calls a C++ function that broadcasts a delegate, and a listener of that delegate calls `Wait()`. This is rare.

### The World Changes During a Wait

Variables keep their values across a `Wait()`, but the `UObject`s they refer to can be destroyed during it. Check every `UObject` again after a `Wait()` before using it. The same applies in the function of a repeating timer.

```lua
Routine(function()
    local PlayerPawn = GetPlayerPawn()
    Wait(10)

    -- The player may have left the world during the wait
    if PlayerPawn:IsValid() then
        PlayerPawn:SetCurrentZoom(0.5)
    end
end)
```

## Who Owns Timers and Routines

Timers and routines belong to the script where their function is defined, the same way delegate listeners do. `ScriptLifecycle.md` covers the rule under `Who Owns a Delegate Listener, a Timer or a Routine`.

Unloading or reloading a Module cancels all its timers and ends all its routines, including those in the middle of a `Wait()`. `OnUnload()` does not need to cancel them. The same happens to the timers and routines of an Object Script when its script instance ends.

Plain Scripts have no Module table, so their timers and routines belong to their Env:

| Started by a Plain Script | Lasts |
| --- | --- |
| a non-repeating timer | until it calls its function |
| a routine | until its function returns, however long its waits are |
| a repeating timer | until its Env is unloaded (for a Game script, until the game quits) |

The handle that would cancel a repeating timer of a Plain Script is lost once the Plain Script has finished. A forgotten listener costs nothing until something broadcasts. A forgotten repeating timer, on the other hand, runs on its own. Therefore, start repeating timers from Modules.

Requiring a Plain Script several times starts its timers and routines that many times, each set independent of the others.

## Latent Engine Functions

Engine functions that wait before they finish, such as `UKismetSystemLibrary.Delay`, cannot be called from a script and raise an error. They belong to the world, while scripts outlive a change of world, so nothing would own the wait. Use a timer or a routine instead.

## The Console

These console commands work on every timer and routine in the game:

| Command | What it does |
| --- | --- |
| `lua.timers` | lists every pending timer and routine |
| `lua.timers.cancelall` | cancels every timer and ends every routine |

`lua.timers.cancelall` is the way to stop a repeating timer started from the console or from a Plain Script.

## See Also

- `Basics.md`: the arguments of `SetTimer()` and the `TimerHandle` methods.
- `ScriptLifecycle.md`: which Module owns a timer, and what unloading removes.
- `Delegates.md`: listeners, which follow the same ownership rule.
