# WoWCreativeLuaAnimGraphInstance

Lua-driven animation graph instance. Obtained via SkeletalMeshComponent:ApplyAnimationGraph(). Drives animation by evaluating a node graph described in Lua.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCreativeLuaAnimGraphInstance)

**Runtime** · Server, Client

**Group** · Components

## BindLocomotionDrive

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Set the single locomotion callback for this graph instance. A later set replaces the previous callback. The argument is that update's DeltaSeconds.

**Parameters**

- `callback` · `function` function(DeltaSeconds). Called on the game thread before PreEvaluate. Replaces any callback already set on this instance.

## GetMontageRemaining

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Seconds left on the post-process montage. Nil when the asset is not ready.

**Returns**

- `result` · `number` Remaining seconds, or nil.

## GetParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the current value of an animation graph parameter. Returns the value typed by the property declaration (float/bool/int/string); nil if the parameter is not declared.

**Parameters**

- `parameterKey` · `string` Parameter name.

**Returns**

- `result` · `Variant` Current value of the parameter, or nil if not declared.

## GetParameterDefaults

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the default value table of all parameters declared by the animation graph. Returns a table { [parameterName] = defaultValue }.

**Returns**

- `result` · `table` Table of parameter name -> default value (float/bool/int/string by declaration).

## LocalFirePressed

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Whether this graph instance's owning pawn is pressing the local fire button (dev only).

**Returns**

- `result` · `boolean` True when PlayerController.bIsPressingFireBtn is held.

## PlayMontage

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Play a montage on the injected post-process slot. Mode is UpperBody or WholeBody.

**Parameters**

- `asset` · `Variant` OfficialPresetID or CustomAssetKey.
- `mode` · `string` UpperBody or WholeBody.
- `blendTime` · `number` Blend seconds.
- `loop` · `boolean` Loop the montage.

**Returns**

- `result` · `boolean` Whether playback started.

## SetMontageBlendAlpha

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Crossfade weight of the post-process montage. 1 is the montage, 0 is locomotion.

**Parameters**

- `alpha` · `number` Blend weight.

## SetParameter

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the current value of an animation graph parameter. The graph's property pins bound via { prop = 'Name' } read this value every frame.

**Parameters**

- `parameterKey` · `string` Parameter name. Must match a property declared in the graph's properties table.
- `value` · `Variant` The value: number (float), boolean, integer, or string.

## StopMontage

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Stop the post-process montage and return to locomotion.

**Returns**

- `result` · `boolean` Whether the stop ran.

## UnbindLocomotionDrive

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Remove the locomotion drive callback from this graph instance.
