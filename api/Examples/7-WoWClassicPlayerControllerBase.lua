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
