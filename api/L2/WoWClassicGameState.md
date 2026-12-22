# WoWClassicGameState

Env-facing WoWClassicGameState wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClassicGameState)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWActor`](WoWActor.md), [`WoWClassicGameStateBase`](WoWClassicGameStateBase.md)

**Environment class** · `EnvLua.Core.WoWClassicGameState`

## Example

[Lua example `WoWClassicGameStateExample`](../Examples/24-WoWClassicGameState.lua)

```lua
-- Server ClassicGameState script. Keep the editor-generated class identity.
---@class WoWClassicGameStateExample:WoWClassicGameState
local WoWClassicGameStateExample = {}
local Base = require("EnvLua.Core.WoWClassicGameState")

---Lua lifecycle override on the existing GameState.
function WoWClassicGameStateExample:OnReceiveBeginPlay()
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
function WoWClassicGameStateExample:OnServerPlayerReconnected(controller)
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

return WoWClass(Base, nil, WoWClassicGameStateExample)
```
