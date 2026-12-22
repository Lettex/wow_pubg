# WoWCustomParticleSystemComponentBase

Env-facing wrapper for user-defined particle system component in creative mode, extending WoWParticleSystemComponentBase with custom BP/editor particle system component classes. Note: Particle is essentially a visual-only component; it is recommended to enable client scripting in WOWHelper and call these APIs on the client side, as calling them on the server may cause unexpected issues.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomParticleSystemComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWParticleSystemComponentBase`](WoWParticleSystemComponentBase.md)

## Fields

### `CustomTimeDilation` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Custom time dilation for the particle system. Controls playback speed (1.0 = normal, 2.0 = double speed).

**Getter implementation**

```lua
function(self)
    -- 引擎 UPROPERTY，双端均可直接读取
    return self.CustomTimeDilation
end
```

**Setter implementation**

```lua
function(self, Value)
    -- 客户端沙箱：纯本地表现，直接写引擎属性
    if Client then
        self.CustomTimeDilation = Value
        return
    end
    -- 服务器沙箱：通过值同步下发到所有客户端
    if self.LuaSetCustomTimeDilation ~= nil then
        self:LuaSetCustomTimeDilation(Value)
    end
end
```

### `bAutoDestroy` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the particle system component should auto-destroy when the system finishes.

**Getter implementation**

```lua
function(self)
    local BPLib = import("ActorEditorComponentBlueprintLibrary")
    return BPLib.GetParticleSystemAutoDestroy(self)
end
```

**Setter implementation**

```lua
function(self, Value)
    -- 客户端沙箱：纯本地表现，不走复制
    if Client then
        local BPLib = import("ActorEditorComponentBlueprintLibrary")
        BPLib.SetParticleSystemAutoDestroy(self, Value)
        return
    end
    -- 服务器沙箱：通过值同步下发到所有客户端
    if self.LuaSetAutoDestroy ~= nil then
        self:LuaSetAutoDestroy(Value)
    end
end
```

## GetFloatParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get a float parameter from the particle system.

**Parameters**

- `ParameterName` · `string` Name of the parameter.

## PlayEffect

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Play the particle effect on all clients via reliable MulticastRPC (triggers SetActive(true, true)).

## PlayEffectForPlayer

**Runtime** · Server

**Mode** · METHOD

**Has override**

Play the particle effect only on the specified player's client via reliable MulticastRPC (triggers SetActive(true, true)). DS-only.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The target player to play the effect on.

## SetActorParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set an actor parameter on the particle system.

**Parameters**

- `ParameterName` · `string` Name of the parameter.
- `Param` · `AActor` Actor value to set.

## SetBeamEndPoint

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set beam end point on all emitter instances. Requires SetTemplate to be called first.

**Parameters**

- `EndPoint` · `FVector` The end point value.

## SetBeamSourceAndEndPoint

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set beam source and end point on all emitter instances in one call. Requires SetTemplate to be called first.

**Parameters**

- `SourcePoint` · `FVector` The source point value.
- `EndPoint` · `FVector` The end point value.

## SetBeamSourcePoint

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set beam source point on all emitter instances. Requires SetTemplate to be called first.

**Parameters**

- `SourcePoint` · `FVector` The source point value.

## SetColorParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set a color parameter on the particle system.

**Parameters**

- `ParameterName` · `string` Name of the parameter.
- `Param` · `FLinearColor` Color value to set.

## SetFloatParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set a float parameter on the particle system.

**Parameters**

- `ParameterName` · `string` Name of the parameter.
- `Param` · `number` Float value to set.

## SetTemplate

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the particle system template. Accepts an EffectPreset.

**Parameters**

- `NewTemplate` · `EffectPreset` EffectPreset

## SetTemplateForPlayer

**Runtime** · Server

**Mode** · METHOD

**Has override**

Set the particle system template only for the specified player. Data replicates via PlayerOverridePSPaths. Passing an empty template clears the override for that player. Accepts an EffectPreset. DS-only.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The target player to set the template for.
- `NewTemplate` · `EffectPreset` EffectPreset. Pass empty to clear this player's override.

## SetVectorParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set a vector parameter on the particle system.

**Parameters**

- `ParameterName` · `string` Name of the parameter.
- `Param` · `FVector` Vector value to set.

## StopEffect

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Stop the particle effect on all clients via reliable MulticastRPC (triggers SetActive(false, true)).

## StopEffectForPlayer

**Runtime** · Server

**Mode** · METHOD

**Has override**

Stop the particle effect only on the specified player's client via reliable MulticastRPC (triggers SetActive(false, true)). DS-only.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The target player to stop the effect on.
