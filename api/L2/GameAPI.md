# GameAPI

Game API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/GameAPI)

**Runtime** · Server, Client

**Group** · Utility

**Allowed globals** · `Game`

**Global wrapper aliases** · `Game`

## CastToPlayer

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Cast an actor to a player character. Use PlayerState/Character APIs instead.

**Parameters**

- `uActor` · `WoWActorBase` Actor object.

**Returns**

- `PlayerCharacter` · `WoWCharacterBase|nil` Cast result as player character.

## CastToVehicle

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated] Cast an actor to a vehicle.

**Parameters**

- `uActor` · `WoWActorBase` Actor object.

**Returns**

- `VehicleActor` · `WoWActorBase|nil` Cast result as vehicle actor.

## ConstructFVectorByLuaTable

**Runtime** · Server, Client

**Mode** · METHOD

Construct FVector from Lua table

**Parameters**

- `LuaTable` · `table` Table containing X/Y/Z coordinates.

**Returns**

- `Vector` · `FVector` Constructed vector value.

## CountActorsWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Count how many actors carry the given tag. Returns 0 when tag is nil/empty. Callable on both Server and Client. Note: the count includes both editor-created actors and engine-spawned actors; iterate the actors and use Actor:IsCustomActor() if you need to distinguish them.

**Parameters**

- `Tag` · `string` Tag name to count.

**Returns**

- `Count` · `number` Number of actors containing the tag.

## FindFirstActorWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return the first actor with the given tag. Returns nil when tag is nil/empty or none matches. Callable on both Server and Client. Note: result may be either an editor-created actor or an engine-spawned actor; use Actor:IsCustomActor() to tell them apart.

**Parameters**

- `Tag` · `string` Tag name to search for.

**Returns**

- `Actor` · `WoWActor|nil` First matched actor, or nil if none.

## GenerateHashID

**Runtime** · Server

**Mode** · METHOD

**Has override**

Generate a unique non-zero uint32 hash ID. Callable on both Server and Client. Note: IDs are generated locally and are NOT synchronized between Server and Client.

**Returns**

- `HashID` · `number` Generated uint32 hash ID (non-zero).

## GetAllActorsWithAllTags

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return actors owning ALL of the given tags. An empty tag list returns all actors (vacuous truth). Callable on both Server and Client. Note: results include both editor-created actors and engine-spawned actors; use Actor:IsCustomActor() to tell them apart.

**Parameters**

- `TagList` · `string[]` Array of tag names to match. Empty list returns all actors.

**Returns**

- `Actors` · `WoWActor[]` Array of matched actors (may be empty).

## GetAllActorsWithAnyTags

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return actors owning ANY of the given tags. An empty tag list returns an empty array. Callable on both Server and Client. Note: results include both editor-created actors and engine-spawned actors; use Actor:IsCustomActor() to tell them apart.

**Parameters**

- `TagList` · `string[]` Array of tag names to match. Empty list returns empty result.

**Returns**

- `Actors` · `WoWActor[]` Array of matched actors (may be empty).

## GetAllActorsWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all actors carrying the given tag. Returns an empty array when tag is nil/empty or no actor matches. Callable on both Server and Client. Note: results include both editor-created actors and engine-spawned actors; use Actor:IsCustomActor() to tell them apart.

**Parameters**

- `Tag` · `string` Tag name to search for.

**Returns**

- `Actors` · `WoWActor[]` Array of matched actors (may be empty).

## GetAllPlayerControllers

**Runtime** · Server

**Mode** · METHOD

Get all player controllers. Server only. On Client, use PlayerState/Character APIs instead.

**Returns**

- `PlayerControllers` · `LuaArray<WoWPlayerControllerBase>` All current player controllers.

## GetAllPlayerPawns

**Runtime** · Server, Client

**Mode** · METHOD

Get all player pawns

**Returns**

- `PlayerPawns` · `LuaArray<WoWCharacterBase>` All current player pawns.

## GetAllPlayerStates

**Runtime** · Server, Client

**Mode** · METHOD

Get all player states

**Returns**

- `PlayerStates` · `LuaArray<WoWPlayerStateBase>` All current player states.

## GetAllVehicles

**Runtime** · Server, Client

**Mode** · METHOD

Get all vehicles

**Returns**

- `Vehicles` · `LuaArray<WoWActorBase>` All current vehicle actors.

## GetGameState

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Exposed method Get Game State.

**Returns**

- `result` · `WoWGameStateBase|nil` The current game state object.

## GetNearestActorWithTag

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Among actors carrying the given tag, return the one nearest to Location. Ties are broken by iteration order (first one wins). Returns nil when tag is nil/empty, Location is nil, or none matches. Callable on both Server and Client. Note: result may be either an editor-created actor or an engine-spawned actor; use Actor:IsCustomActor() to tell them apart.

**Parameters**

- `Location` · `FVector` Reference location.
- `Tag` · `string` Tag name to search for.

**Returns**

- `Actor` · `WoWActor|nil` Nearest matched actor, or nil if none.

## GetPlayerCharacterByPlayerKey

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the player character (pawn) by PlayerKey. On Server: PlayerKey is required and returns the character of the specified player. On Client: PlayerKey is optional (omit for the local player's character, or pass one explicitly). Note: on the Client only PlayerCharacters currently visible/relevant to this client are accessible (subject to network relevancy).

**Parameters**

- `PlayerKey` · `number|nil` The player key to query. Required on Server; optional on Client (defaults to the local player when omitted).

**Returns**

- `result` · `WoWCharacterBase|nil` The player character object, or nil if not found.

## GetPlayerControllerByPlayerKey

**Runtime** · Server

**Mode** · METHOD

**Has override**

Get the player controller by PlayerKey. Server only. On Client, use GetPlayerStateByPlayerKey or GetPlayerCharacterByPlayerKey instead.

**Parameters**

- `PlayerKey` · `number` The player key to query.

**Returns**

- `result` · `WoWPlayerControllerBase|nil` The player controller object, or nil if not found.

## GetPlayerKey

**Runtime** · Server, Client

**Mode** · METHOD

Get a player key

**Parameters**

- `uPlayer` · `WoWCharacterBase` Player pawn object.

**Returns**

- `PlayerKey` · `number|nil` Player key value.

## GetPlayerStateByPlayerKey

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the player state by PlayerKey. On Server: PlayerKey is required and returns the state of the specified player. On Client: PlayerKey is optional (omit for the local player's state, or pass one explicitly). Note: on the Client only the PlayerStates of the local player and teammates in the same team are accessible.

**Parameters**

- `PlayerKey` · `number|nil` The player key to query. Required on Server; optional on Client (defaults to the local player when omitted).

**Returns**

- `result` · `WoWPlayerStateBase|nil` The player state object, or nil if not found.

## IsAlive

**Runtime** · Server, Client

**Mode** · METHOD

Check if a character is alive

**Parameters**

- `uCharacter` · `WoWCharacterBase` Character object.

**Returns**

- `bIsAlive` · `boolean` True when the character is alive.

## IsPlayerAlive

**Runtime** · Server, Client

**Mode** · METHOD

Check if a player is alive

**Parameters**

- `nPlayerKey` · `number` Player key.

**Returns**

- `bIsAlive` · `boolean` True when the player is alive.

## RegisterActorPerceivable

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Register Actor as a perception stimuli source (sight) so AI can perceive it.

**Parameters**

- `Actor` · `WoWActor` Target actor to register.

**Returns**

- `bSuccess` · `boolean` True on success.

## UObjectToString

**Runtime** · Server, Client

**Mode** · METHOD

Get UObject information

**Parameters**

- `uobj` · `WoWObjectBase` Target UObject.

**Returns**

- `ObjectInfo` · `string` String representation of the UObject.

## UnRegisterActorPerceivable

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Unregister Actor from perception system (sight).

**Parameters**

- `Actor` · `WoWActor` Target actor to unregister.

**Returns**

- `bSuccess` · `boolean` True on success.
