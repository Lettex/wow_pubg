# WoWPawnBase

WoW pawn wrapper - limited access to pawn information and actions

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWPawnBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWActorBase`](WoWActorBase.md)

## Fields

### `bUseControllerRotationYaw` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

If true, this Pawn's yaw will be updated to match the Controller's ControlRotation yaw, if controlled by a PlayerController.

## AddMovementInput

**Runtime** · Server, Client

**Mode** · METHOD

Add movement input along the given world direction vector (usually normalized) scaled by 'ScaleValue'. If ScaleValue < 0, movement will be in the opposite direction. Base Pawn classes won't automatically apply movement, it's up to the user to do so in a Tick event. Subclasses such as Character and DefaultPawn automatically handle this input and move

**Parameters**

- `WorldDirection` · `FVector` Direction in world space to apply input
- `ScaleValue` · `number` Scale to apply to input. This can be used for analog input, ie a value of 0.5 applies half the normal value, while -1.0 would reverse the direction.
- `bForce` · `boolean` If true always add the input, ignoring the result of IsMoveInputIgnored().

## Example

[Lua example `WoWPawnBaseExample`](../Examples/27-WoWPawnBase.lua)

```lua
-- Setup: this movement example belongs in the ClassicPlayerController script.
-- For a custom Pawn/Character's own Actor script, select that Actor in the
-- Advanced Editor PC interface and bind its corresponding script there.
-- Keep the controller input callbacks here; do not bind this controller class
-- as the controlled Pawn's Actor script.

-- Client controller script: custom tagged pawns use camera-relative movement.
-- Untagged pawns retain the built-in Classic MoveForward/MoveRight behavior.
-- Copy into the editor-generated ClassicPlayerController class.
---@class WoWPawnBaseExample:WoWClassicPlayerController
local WoWPawnBaseExample = {}
local Base = require("EnvLua.Core.WoWClassicPlayerController")

---Override the Lua BeginPlay callback on the existing controller.
function WoWPawnBaseExample:OnReceiveBeginPlay()
    -- Binding these delegates takes over axis input; forward both axes below.
    self:AddEnvControlEvent(self, "MoveForwardDelegate", self.OnMoveForwardDelegate, self)
    self:AddEnvControlEvent(self, "MoveRightDelegate", self.OnMoveRightDelegate, self)
end

---Forward input into the currently possessed pawn, including pawn changes.
---@param Rate number Axis input in [-1, 1]; do not multiply by delta time.
function WoWPawnBaseExample:OnMoveForwardDelegate(Rate)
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
function WoWPawnBaseExample:OnMoveRightDelegate(Rate)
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

return WoWClass(Base, nil, WoWPawnBaseExample)
```
