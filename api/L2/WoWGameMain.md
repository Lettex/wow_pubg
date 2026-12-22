# WoWGameMain

Sandbox env WoWGameMain base wrapper for player override entry.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWGameMain)

**Runtime** · Server, Client

**Group** · Utility

**Extends** · [`WoWObjectBase`](WoWObjectBase.md)

**Environment class** · `EnvLua.Core.WoWGameMain`

## OnDestroy

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Cleanup callback before sandbox VM release. VP events registered via AddVPEvent are auto-removed after this callback returns.

## OnGameEnd

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback when game process finishes.

## OnGameInitialize

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback after the game process is launched and map data, build data, and script package environment have finished initializing, before any player has joined.

## OnGameProcessEvent

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Advanced game-process dispatch callback. Override with care: if you replace it without preserving base dispatch, OnGameMatchStart/OnGameStart/OnRoundStart/OnRoundEnd/OnGameEnd will no longer be forwarded automatically.

**Parameters**

- `GameProcessType` · `any` Current game process enum value.
- `Round` · `number` Round index for round-based game process states.

## OnGameStart

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback when game process enters start.

## OnRoundEnd

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback when a round ends.

**Parameters**

- `Round` · `number` Current round index.

## OnRoundStart

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback when a round starts.

**Parameters**

- `Round` · `number` Current round index.

## OnStart

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Primary game main start callback. Called from host bridge _OnStart after the default game-process listener is registered.
