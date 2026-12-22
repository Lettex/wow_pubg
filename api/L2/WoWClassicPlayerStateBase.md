# WoWClassicPlayerStateBase

WoW ClassicPlayerState wrapper - ClassicPlayerState-specific information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClassicPlayerStateBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWPlayerStateBase`](WoWPlayerStateBase.md)

## Fields

### `PlayerStateTeamChanged` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params(TeamId:integer) Triggered when the player's team changes.

## Example

[Lua example `WoWClassicPlayerStateBaseExample`](../Examples/8-WoWClassicPlayerStateBase.lua)

```lua
-- Server ClassicPlayerState script. Keep the editor-generated class identity.
-- OnReceiveBeginPlay overrides the Lua callback dispatched for the existing UE
-- PlayerState. It does not replace native C++ PlayerState behavior.
---@class WoWClassicPlayerStateBaseExample:WoWClassicPlayerState
local WoWClassicPlayerStateBaseExample = {}
local Base = require("EnvLua.Core.WoWClassicPlayerState")

function WoWClassicPlayerStateBaseExample:OnReceiveBeginPlay()
    -- Lua fields here are local to this script instance, not replicated UPROPERTYs.
    self.TestCustomStr = "custom state"
    self.TestCustomNum = 100
    self.TestCustomBool = true
    self:InspectPlayerStates()
end

---Read custom Lua data through the public player enumeration, as in the source.
function WoWClassicPlayerStateBaseExample:InspectPlayerStates()
    -- GetAllPlayers returns a Lua table; this is not a zero-based LuaArray.
    local players = CreativeGameAPI.GetAllPlayers(0, false)
    for _, state in ipairs(players) do
        print("Player:", state.PlayerName, state:GetPlayerKey())
        if state == self then
            print("Same PlayerState instance:", state.TestCustomStr, state.TestCustomNum, state.TestCustomBool)
        end
    end
end

return WoWClass(Base, nil, WoWClassicPlayerStateBaseExample)
```
