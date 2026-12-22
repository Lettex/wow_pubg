# WoWClassicPlayerControllerBase

WoW ClassicPlayerController wrapper - ClassicPlayerController-specific information

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClassicPlayerControllerBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWPlayerControllerBase`](WoWPlayerControllerBase.md)

## Fields

### `MoveForwardDelegate` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params(Rate:number) Multicast delegate that takes over the player's forward input on client. Rate indicates the forward input axis value (positive for forward, negative for backward).

### `MoveRightDelegate` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params(Rate:number) Multicast delegate that takes over the player's lateral (right/left) input on client. Rate indicates the lateral input axis value (positive for right, negative for left).

### `MoveUpDelegate` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params(Rate:number) Multicast delegate that takes over the player's vertical (up/down) input on client. Rate indicates the vertical input axis value (positive for up, negative for down).

### `RotatorInputDelegate` · `delegate`

**Runtime** · Client

**Mode** · READ_ONLY

Delegate Params(Yaw:number, Pitch:number) Multicast delegate that takes over the player's screen rotation input on client. Yaw is the horizontal rotation input, Pitch is the vertical rotation input.

## MoveForward

**Runtime** · Client

**Mode** · METHOD

**Has override**

Drive the possessed pawn's forward/backward movement on client. Typically bound to the vertical movement input axis.

**Parameters**

- `Rate` · `number` Forward input axis value (positive for forward, negative for backward).

## MoveRight

**Runtime** · Client

**Mode** · METHOD

**Has override**

Drive the possessed pawn's right/left movement on client. Typically bound to the horizontal movement input axis.

**Parameters**

- `Rate` · `number` Lateral input axis value (positive for right, negative for left).

## MoveUp

**Runtime** · Client

**Mode** · METHOD

**Has override**

Drive the possessed pawn's up/down movement on client. Typically bound to the vertical (fly/swim) input axis.

**Parameters**

- `Rate` · `number` Vertical input axis value (positive for up, negative for down).

## TurnCamera

**Runtime** · Client

**Mode** · METHOD

**Has override**

External camera turn input interface: trigger a single camera turn with the given input amounts. Equivalent to the last step of swipe-driven turning, without affecting any real-finger state or cache maintained by TouchMove.

**Parameters**

- `YawRate` · `number` Horizontal (yaw) turn input amount.
- `PitchRate` · `number` Vertical (pitch) turn input amount.

## Example

[Lua example `WoWClassicPlayerControllerBaseExample`](../Examples/7-WoWClassicPlayerControllerBase.lua)

```lua
-- Setup: this movement example belongs in the ClassicPlayerController script.
-- For a custom Pawn/Character's own Actor script, select that Actor in the
-- Advanced Editor PC interface and bind its corresponding script there.
-- Keep the controller input callbacks here; do not bind this controller class
-- as the controlled Pawn's Actor script.

-- Client controller script: custom tagged pawns use camera-relative movement.
-- Untagged pawns retain the built-in Classic MoveForward/MoveRight behavior.
-- Copy into the editor-generated ClassicPlayerController class.
---@class WoWClassicPlayerControllerBaseExample:WoWClassicPlayerController
local WoWClassicPlayerControllerBaseExample = {}
local Base = require("EnvLua.Core.WoWClassicPlayerController")

---Override the Lua BeginPlay callback on the existing controller.
function WoWClassicPlayerControllerBaseExample:OnReceiveBeginPlay()
    -- Binding these delegates takes over axis input; forward both axes below.
    self:AddEnvControlEvent(self, "MoveForwardDelegate", self.OnMoveForwardDelegate, self)
    self:AddEnvControlEvent(self, "MoveRightDelegate", self.OnMoveRightDelegate, self)
end

---Forward input into the currently possessed pawn, including pawn changes.
---@param Rate number Axis input in [-1, 1]; do not multiply by delta time.
function WoWClassicPlayerControllerBaseExample:OnMoveForwardDelegate(Rate)
    ---@type WoWCharacterBase
    local uPawn = self:GetPlayerPawn()
    if not uPawn or not uPawn:IsValid() then return end
    if uPawn:ActorHasTag("NewCharacter") then
        -- Use yaw only so looking up does not tilt ground movement.
        -- AddMovementInput queues input; a movement component must consume it.
        local yaw = self:GetControlRotation().Yaw * math.pi / 180
        local direction = Game:ConstructFVectorByLuaTable({
            X = math.cos(yaw),
            Y = math.sin(yaw),
            Z = 0,
        })
        uPawn:AddMovementInput(direction, Rate, false)
    else
        -- The Wrapper bypasses the delegate here, avoiding recursive input dispatch.
        self:MoveForward(Rate)
    end
end

---Forward input into the currently possessed pawn, including pawn changes.
---@param Rate number Axis input in [-1, 1]; do not multiply by delta time.
function WoWClassicPlayerControllerBaseExample:OnMoveRightDelegate(Rate)
    ---@type WoWCharacterBase
    local uPawn = self:GetPlayerPawn()
    if not uPawn or not uPawn:IsValid() then return end
    if uPawn:ActorHasTag("NewCharacter") then
        -- Use yaw only so looking up does not tilt ground movement.
        -- AddMovementInput queues input; a movement component must consume it.
        local yaw = self:GetControlRotation().Yaw * math.pi / 180
        local direction = Game:ConstructFVectorByLuaTable({
            X = -math.sin(yaw),
            Y = math.cos(yaw),
            Z = 0,
        })
        uPawn:AddMovementInput(direction, Rate, false)
    else
        self:MoveRight(Rate)
    end
end

return WoWClass(Base, nil, WoWClassicPlayerControllerBaseExample)
```
