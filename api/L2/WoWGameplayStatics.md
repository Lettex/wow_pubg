# WoWGameplayStatics

Gameplay Statics API wrapper. Please import('WoWGameplayStatics') to use.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWGameplayStatics)

**Runtime** · Server, Client

**Group** · Utility

## GetAllActorsOfClass

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all actors matching a class. To get all pawns, call WoWGameplayStatics.GetAllActorsOfClass(CGameWorld, import("WoWPawnBase")). The result is a LuaArray: use Actors:Num() for its size and Actors:Get(Index) with a zero-based index.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.
- `ActorClass` · `Class` Actor class to query. Use import("WoWPawnBase") to query all pawns.

**Returns**

- `Actors` · `WoWActor[]` LuaArray of matching actors. Read it with Actors:Num() and Actors:Get(Index); Index starts at 0.

## GetAllActorsWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Exposed method Get All Actors With Tag.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.
- `Tag` · `string` Parameter Tag.

**Returns**

- `Actors` · `WoWActor[]` All actors matching the tag.

## GetCurrentLanguage

**Runtime** · Client

**Mode** · METHOD

**Has override**

Get the current language code (ar, de, en, es, fr, HK, id, ja, ko, ms, pt, ru, th, tr, zh-TW, vi, zh, hi, uz, ur, my, nl).

**Returns**

- `Language` · `string|nil` Language code (e.g. 'en' or 'zh-TW'), or nil if unavailable.

## GetGameMode

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Game Mode.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.

**Returns**

- `GameMode` · `WoWGameModeBase|nil` Current game mode instance.

## GetGameState

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Game State.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.

**Returns**

- `GameState` · `WoWGameStateBase|nil` Current game state instance.

## GetLocalPlayerCharacter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the local player character.

**Returns**

- `PlayerCharacter` · `WoWCharacter|nil` The local player character, or nil if unavailable.

## GetLocalPlayerController

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the local player controller.

**Returns**

- `PlayerController` · `WoWPlayerController|nil` The local player controller, or nil if unavailable.

## GetLocalPlayerPawn

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the local player pawn.

**Returns**

- `PlayerPawn` · `WoWPawn|nil` The local player pawn, or nil if unavailable.

## GetLocalPlayerState

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the local player state.

**Returns**

- `PlayerState` · `WoWPlayerStateBase|nil` The local player state, or nil if unavailable.

## GetPlayerCharacter

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Player Character.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.
- `PlayerIndex` · `number|nil` Parameter Player Index.

**Returns**

- `PlayerCharacter` · `WoWCharacter|nil` Player character at the index.

## GetPlayerController

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Player Controller.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.
- `PlayerIndex` · `number|nil` Parameter Player Index.

**Returns**

- `PlayerController` · `WoWPlayerController|nil` Player controller at the index.

## GetPlayerPawn

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Player Pawn.

**Parameters**

- `WorldContextObject` · `WoWObject` World context object. Recommend passing CGameWorld.
- `PlayerIndex` · `number|nil` Parameter Player Index.

**Returns**

- `PlayerPawn` · `WoWPawn|nil` Player pawn at the index.
