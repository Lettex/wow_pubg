# WoWSTExtraCharacterBase

WoWSTExtraCharacterBase

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSTExtraCharacterBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWCharacterBase`](WoWCharacterBase.md)

## Fields

### `Health` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Current health

### `HealthMax` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Maximum health

### `bIsFakePlayer` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Whether this character is a fake player (armed AI or human bot)

**Getter implementation**

```lua
function(character)
    if not character or not slua.isValid(character) then
        return false
    end
    local SpawnManager = GetCreativeSpawnManager()
    if not SpawnManager then
        return false
    end
    return SpawnManager:IsAIPlayer(character)
end
```

## GetPlayerPawnState

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get all current pawn states of the character.

**Returns**

- `PawnStates` · `table` Current pawn state list.

## HasPlayerPawnState

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check if character has a specific pawn state (UGCLuaPawnState)

**Parameters**

- `UGCLuaPawnState` · `UGCLuaPawnState` Target pawn state to check.

**Returns**

- `bHasState` · `boolean` True when the character has the target state.

## IsAlive

**Runtime** · Server, Client

**Mode** · METHOD

Check if pawn is alive
