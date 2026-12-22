# WoWNetInterface

Shared network communication interface (NetUtil forwarding methods).

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWNetInterface)

**Runtime** · Server, Client

**Group** · Utility

## CallClientFunction

**Runtime** · Server

**Mode** · METHOD

Server -> Single Client (Unicast). Invoke a same-named function on this object at the given client.

**Parameters**

- `PC` · `WoWPlayerControllerBase` Target PlayerController (the unicast client).
- `FuncName` · `string` The function name to invoke on client side of this object.
- `...` · `any` Arguments forwarded to the client-side function.

**Returns**

- `bSent` · `boolean` True if the call was sent.

## CallClientFunctionMulticast

**Runtime** · Server

**Mode** · METHOD

Server -> All Relevant Clients (Multicast). Invoke a same-named function on this object at every relevant client.

**Parameters**

- `FuncName` · `string` The function name to invoke on client side of this object.
- `...` · `any` Arguments forwarded to the client-side function.

## CallServerFunction

**Runtime** · Client

**Mode** · METHOD

Client -> Server. Invoke a same-named function on this object at server side.

**Parameters**

- `FuncName` · `string` The function name to invoke on server side of this object.
- `...` · `any` Arguments forwarded to the server-side function.

**Returns**

- `bSent` · `boolean` True if the call was sent.

## PushReplicatedPropertyValue

**Runtime** · Server

**Mode** · METHOD

Push a new value of a replicated property on this object to relevant clients. Server side only.

**Parameters**

- `PropertyName` · `string` The replicated property name previously registered via RegisterReplicatedProperty.
- `NewValue` · `any` The new value to push to relevant clients.

## RegisterReplicatedProperty

**Runtime** · Server

**Mode** · METHOD

Register a dynamic replicated property on this object for network replication. Server side only.

**Parameters**

- `PropertyName` · `string` The property name to register for replication.
- `InitialValue` · `any` The initial value of the property.

## RegisterServerFunction

**Runtime** · Server

**Mode** · METHOD

Server side only. CallServerFunction can only invoke methods that have been registered via this API.

**Parameters**

- `FuncName` · `string` The function name to whitelist for CallServerFunction invocation.

## Example

[Lua example `WoWNetInterfaceExample`](../Examples/38-WoWNetInterface.lua)

```lua
-- Setup: in the Advanced Editor PC interface, select the target Actor
-- and bind the corresponding script to that Actor. Saving a Lua file alone
-- does not attach it or make its lifecycle callbacks run.
-- Use the Actor type and client/server side specified below. Copy the example
-- callbacks into its editor-generated script and keep that script's class identity.

--[[
    CallServerFunction&RegisterServerFunction
        ClientOnly. Invoke a same-named function on this object on the server side.
        1. Call RegisterServerFunction on the server side to whitelist the function name for invocation.
        2. Call CallServerFunction on the client side to invoke the function on the server side.
]]--

--[[
    CallClientFunction
        ServerOnly, single client (unicast). Invoke a same-named function on this object on the given client.
        1. Call CallClientFunction on the server side to invoke the function on the client that owns the specified PlayerController.

    CallClientFunctionMulticast
        ServerOnly, all relevant clients (multicast). Invoke a same-named function on this object on every relevant client.
        1. Call CallClientFunctionMulticast on the server side to invoke the function on all relevant clients.    
]]--

--[[
    RegisterReplicatedProperty&PushReplicatedPropertyValue
        ServerOnly. Push a new value of a replicated property on this object to relevant clients.
        1. Call RegisterReplicatedProperty on the server side to register the property for replication.
        2. Call PushReplicatedPropertyValue on the server side to push the new value to relevant clients.
        3. The network module automatically calls OnRep_PropertyName on the client side, passing in OldValue and NewValue.
]]--


-- Replicated actor script installed on both server and client.
-- Crouch increments TestProp on the server; clients receive OnRep_TestProp.
-- Jump demonstrates two independent paths: client RPC and server button event.
-- The targeted ClientJump call is NOT an acknowledgement of ServerJump.
-- Prone demonstrates a server multicast to relevant clients.
-- This project routes RPCs through its network manager; native UE RPC ownership
-- rules alone do not describe this Wrapper. The target needs an actor channel.
-- Initialize both sides before interaction; sending is not server completion.
if WoWClient then
    ---@class WoWNetInterfaceExample:WoWActor
    local WoWNetInterfaceExample = {}

    local WoWActor = require("EnvLua.Core.WoWActor")


    --- Callback for Actor BeginPlay.
    function WoWNetInterfaceExample:OnReceiveBeginPlay() 
        self:AddVPEvent(RcEventIdDefine.PlayerNativeButtonPressed, self.OnJumpPressed, self, nil, GameplayButtonType.GameplayButtonType_Jump)
    end


    ---Observe replicated state; do not assume every intermediate server value arrives.
    ---@param OldValue number|nil Previous received value; nil on first receipt.
    ---@param NewValue number Latest received value.
    function WoWNetInterfaceExample:OnRep_TestProp(OldValue, NewValue)
        print("[UGCNetUtil]OnRep_TestProp", OldValue, NewValue)
    end

    --- Triggered when a player presses the jump button.
    ---@param PlayerState WoWPlayerStateBase
    ---@param ButtonType number GameplayButtonType value.
    function WoWNetInterfaceExample:OnJumpPressed(PlayerState, ButtonType)
        print("[UGCNetUtil] Client CallServerFunction ServerJump")
        self:CallServerFunction("ServerJump", ButtonType)
    end

    --- Receives a server->client unicast call for the jump action.
    function WoWNetInterfaceExample:ClientJump(ButtonType)
        print("[UGCNetUtil] Client CallClientFunction ClientJump ButtonType:" .. tostring(ButtonType))
    end

    --- Receives a server->all-clients multicast call for the prone action.
    function WoWNetInterfaceExample:ClientProne(ButtonType)
        print("[UGCNetUtil] Client CallClientFunctionMulticast ClientProne ButtonType:" .. tostring(ButtonType))
    end

    local CWoWNetInterfaceExample = WoWClass(WoWActor, nil, WoWNetInterfaceExample)
    return CWoWNetInterfaceExample
else
    ---@class WoWNetInterfaceExample:WoWActor
    local WoWNetInterfaceExample = {}

    local WoWActor = require("EnvLua.Core.WoWActor")


    --- Callback for Actor BeginPlay.
    function WoWNetInterfaceExample:OnReceiveBeginPlay() 
        self.TestProp = 100
        -- Register TestProp as a replicated property. This performs one initial server-to-client sync; later, use PushReplicatedPropertyValue to push new values to clients.
        self:RegisterReplicatedProperty("TestProp", self.TestProp)
        -- A function existing on the object is not enough: register it for RPC.
        self:RegisterServerFunction("ServerJump")

        -- Listen for player native button press events: crouch / jump / prone.
        self:AddVPEvent(RcEventIdDefine.PlayerNativeButtonPressed, self.OnCrouchPressed, self, nil, GameplayButtonType.GameplayButtonType_Crouch)
        self:AddVPEvent(RcEventIdDefine.PlayerNativeButtonPressed, self.OnJumpPressed, self, nil, GameplayButtonType.GameplayButtonType_Jump)
        self:AddVPEvent(RcEventIdDefine.PlayerNativeButtonPressed, self.OnPronePressed, self, nil, GameplayButtonType.GameplayButtonType_Prone)
    end


    --- Triggered when a player presses the crouch button.
    function WoWNetInterfaceExample:OnCrouchPressed(PlayerState, ButtonType)
        self.TestProp = self.TestProp + 1
        print("[UGCNetUtil] Server PushReplicatedPropertyValue TestProp:" .. tostring(self.TestProp))
        -- Push the new value to all relevant clients; they will receive OnRep_TestProp.
        self:PushReplicatedPropertyValue("TestProp", self.TestProp)
    end

    --- Triggered when a player presses the jump button.
    ---@param PlayerState WoWPlayerStateBase
    ---@param ButtonType number GameplayButtonType value.
    function WoWNetInterfaceExample:OnJumpPressed(PlayerState, ButtonType)
        if not PlayerState then return end
        local PC = PlayerState:GetOwner()
        if not PC then return end
        print("[UGCNetUtil] Server CallClientFunction ClientJump")
        self:CallClientFunction(PC, "ClientJump", ButtonType)
    end

    --- Triggered when a player presses the prone button.
    function WoWNetInterfaceExample:OnPronePressed(PlayerState, ButtonType)
        print("[UGCNetUtil] Server CallClientFunctionMulticast ClientProne")
        self:CallClientFunctionMulticast("ClientProne", ButtonType)
    end

    --- Receives a client->server call for the jump action.
    ---@param ButtonType number GameplayButtonType value from the client.
    function WoWNetInterfaceExample:ServerJump(ButtonType)
        -- Registration permits dispatch, not arbitrary gameplay authority.
        if ButtonType ~= GameplayButtonType.GameplayButtonType_Jump then return end
        print("[UGCNetUtil] Server CallServerFunction ServerJump ButtonType:" .. tostring(ButtonType))
    end

    local CWoWNetInterfaceExample = WoWClass(WoWActor, nil, WoWNetInterfaceExample)
    return CWoWNetInterfaceExample
end
```
