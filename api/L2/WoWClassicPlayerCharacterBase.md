# WoWClassicPlayerCharacterBase

WoW ClassicPlayerCharacter wrapper - ClassicPlayerCharacter-specific information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClassicPlayerCharacterBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWSTExtraBaseCharacterBase`](WoWSTExtraBaseCharacterBase.md)

## AddForbiddenState

**Runtime** · Server

**Mode** · METHOD

Add a forbidden state to this player character (server only).

**Parameters**

- `ForbiddenState` · `Enum_ForbiddenPawnState` The forbidden state to add.

## RemoveForbiddenState

**Runtime** · Server

**Mode** · METHOD

Remove a forbidden state from this player character (server only).

**Parameters**

- `ForbiddenState` · `Enum_ForbiddenPawnState` The forbidden state to remove.

## Example

[Lua example `WoWClassicPlayerCharacterBaseExample`](../Examples/6-WoWClassicPlayerCharacterBase.lua)

```lua
---@class WoWClassicPlayerCharacterBaseExample
local Example = {}

-- A narrow adaptation of a treadmill zone's enter/leave attack restriction.
-- Reward, animation and ownership systems remain outside this example.
-- Use a single zone that owns this restriction; this excerpt does not arbitrate
-- stacked restrictions from other zones, buffs or gameplay systems.
-- The source uses CreativeGameAPI; here the current Classic character Wrapper
-- receives the same forbidden-state operation on the resolved player pawn.
---@param owner WoWObject Event owner; call once during its initialization.
---@param triggerUUID number Configured trigger area UUID.
---@param resolveCharacter fun(state:WoWPlayerStateBase):WoWClassicPlayerCharacterBase|nil
function Example.Run(owner, triggerUUID, resolveCharacter)
    assert(not WoWClient, "Run on the server")
    owner:AddVPEvent(RcEventIdDefine.TriggerAreaEnter, function(area, state)
        local character = resolveCharacter(state)
        if character then character:AddForbiddenState(ForbiddenPawnStat.ForbbiddenAttack) end
    end, nil, triggerUUID)
    owner:AddVPEvent(RcEventIdDefine.TriggerAreaLeave, function(area, state)
        local character = resolveCharacter(state)
        if character then character:RemoveForbiddenState(ForbiddenPawnStat.ForbbiddenAttack) end
    end, nil, triggerUUID)
end

return Example
```
