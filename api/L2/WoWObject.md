# WoWObject

Env-facing WoWObject wrapper for player inheritance and helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWObject)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWObjectBase`](WoWObjectBase.md)

**Environment class** · `EnvLua.Core.WoWObject`

## AddCustomEvent

**Runtime** · Server, Client

**Mode** · METHOD

Register a custom event listener.

**Parameters**

- `EventName` · `string` Custom event name.
- `Func` · `function` Callback function.
- `Caller` · `table|nil` Optional callback caller context.

## AddEnvControlEvent

**Runtime** · Server, Client

**Mode** · METHOD

Register a control event listener and auto-clean it on Release.

**Parameters**

- `Control` · `any` Control object.
- `EventName` · `string` Control event name.
- `Func` · `function` Callback function.
- `Caller` · `table|nil` Optional callback caller context.

## AddTimer

**Runtime** · Server, Client

**Mode** · METHOD

Create a timer through WoWTimerMgr and auto-clean it on Release.

**Parameters**

- `delay` · `number` Initial delay in seconds.
- `func` · `function` Timer callback.
- `count` · `number|nil` Repeat count, nil or <= 0 for infinite loop.
- `timeInterval` · `number|nil` Loop interval in seconds.

## AddTimerOnce

**Runtime** · Server, Client

**Mode** · METHOD

Create a one-shot timer.

**Parameters**

- `delay` · `number` Delay in seconds.
- `func` · `function` Timer callback.

## AddVPEvent

**Runtime** · Server, Client

**Mode** · METHOD

Register a VP event listener and auto-clean it on Release.

**Parameters**

- `EventID` · `number` VP event id.
- `Func` · `function` Callback function.
- `Caller` · `table|nil` Optional callback caller context. Regularly, `self` is passed here
- `...` · `any[]` listen parameters

## GetProxy

**Runtime** · Server, Client

**Mode** · METHOD

Get the wrapped proxy object.

## GetWoWObjectID

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Get the unique object id used for VP event registration.

## GetWrappedClassName

**Runtime** · Server, Client

**Mode** · METHOD

**Hidden in the Lua environment**

Get the wrapper class name of the wrapped object.

## IsSandboxWrapped

**Runtime** · Server, Client

**Mode** · METHOD

Check whether this object is a sandbox wrapped object.

## PostCustomEvent

**Runtime** · Server, Client

**Mode** · METHOD

Post a custom event by name.

**Parameters**

- `EventName` · `string` Custom event name.
- `...` · `any[]` listen parameters

## Release

**Runtime** · Server, Client

**Mode** · METHOD

Release all tracked VP events, custom events, control events, and timers.

## RemoveCustomEvent

**Runtime** · Server, Client

**Mode** · METHOD

Remove a custom event listener.

**Parameters**

- `EventName` · `string` Custom event name.
- `Func` · `function` Original callback function.
- `Caller` · `table|nil` Optional callback caller context.

## RemoveEnvControlEvent

**Runtime** · Server, Client

**Mode** · METHOD

Remove a control event listener.

**Parameters**

- `Control` · `any` Control object.
- `EventName` · `string` Control event name.
- `Func` · `function|nil` Optional callback to remove.
- `Caller` · `table|nil` Optional callback caller context.

## RemoveTimer

**Runtime** · Server, Client

**Mode** · METHOD

Remove a timer tracked by this object.

**Parameters**

- `timerId` · `number` Timer id.

## RemoveVPEvent

**Runtime** · Server, Client

**Mode** · METHOD

Remove a previously registered VP event listener.

**Parameters**

- `EventID` · `number` VP event id.
- `Func` · `function` Original callback function.
- `Caller` · `table|nil` Optional callback caller context.

## ToDebugString

**Runtime** · Server, Client

**Mode** · METHOD

Get a debug string for the wrapped object.
