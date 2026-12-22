# WoWClassicGameStateBase

WoW ClassicGameState wrapper - ClassicGameState-specific information. This object can be obtained via Game:GetGameState().

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClassicGameStateBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWGameStateBase`](WoWGameStateBase.md)

## Fields

### `OnClientGameRecovered` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params() Client-side notification from ApplyRecoveredGameStateData during the game-state recovery path. This path is also used outside reconnection. Refresh local presentation from current state; this event does not guarantee that all widgets, assets or replicated data are ready.

### `OnServerPlayerReconnected` · `delegate`

**Runtime** · Server

**Mode** · READ_ONLY

Delegate Params(RecoveredPlayerController:WoWPlayerControllerBase) Server-side notification when ProcessClientGameStateDataRequest receives reason Reconnect. Unlike the internal OnServerGameRecovered event, other recovery reasons do not trigger this delegate. Use the supplied controller to locate the returning player and re-send current presentation state through existing game logic. Do not reset progression or grant join rewards. This notification is not an acknowledgement that the client has finished recovery.

## IsEditorMode

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether the game is currently running in editor mode.

**Returns**

- `bIsEditorMode` · `boolean` is currently running in editor mode.

## Example

[Lua example `WoWClassicGameStateBaseExample`](../Examples/9-WoWClassicGameStateBase.lua)

```lua
-- Server ClassicGameState script. Keep the editor-generated class identity.
---@class WoWClassicGameStateBaseExample:WoWClassicGameState
local WoWClassicGameStateBaseExample = {}
local Base = require("EnvLua.Core.WoWClassicGameState")

---Lua lifecycle override on the existing GameState.
function WoWClassicGameStateBaseExample:OnReceiveBeginPlay()
    assert(not WoWClient, "Register the reconnect listener on the server")
    -- This Lua tag is not automatically replicated to clients.
    self.GameStateCustomTag = "game state sample"
    local state = Game:GetGameState()
    print("Same GameState:", state == self, state and state.GameStateCustomTag)
    print("Editor mode:", self:IsEditorMode())
    -- Register once on GameState, not once per player or on every reconnect.
    -- The current public delegate is OnServerPlayerReconnected. Older maps
    -- used OnServerGameRecovered, an internal event with broader semantics.
    self:AddEnvControlEvent(self, "OnServerPlayerReconnected", self.OnServerPlayerReconnected, self)
end

---Observe the server's reconnect-specific notification for one player.
---This is a project event, not a standard UE GameState lifecycle callback.
---@param controller WoWPlayerControllerBase
function WoWClassicGameStateBaseExample:OnServerPlayerReconnected(controller)
    if not controller or not controller:IsValid() then return end
    local state = controller:GetPlayerState()
    if not state or not state:IsValid() then return end
    -- Read the player's current server state. Reconnecting is not a new join:
    -- do not reset score, inventory, round progress or award a join reward here.
    print("Reconnected player:", state:GetPlayerKey(), state.PlayerName)
    -- This map only demonstrates notification and identity lookup. In an
    -- existing game, this is an integration point for re-sending that player's
    -- current presentation state through the game's existing synchronization.
    -- Reapply current values rather than incrementing rewards or restarting a
    -- timer. The same player may disconnect and reconnect more than once.
    -- The server has sent its recovery RPC; this is NOT a client-ready ACK.
    -- Do not assume the client's widgets, Pawn or asynchronous assets are ready.
    -- OnClientGameRecovered is a separate no-argument client notification for
    -- the broader recovery path; it is not a guarantee that every UI has loaded.
end

return WoWClass(Base, nil, WoWClassicGameStateBaseExample)
```
