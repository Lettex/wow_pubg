# WoWSkeletalMeshComponentBase

Skeletal Mesh Component wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSkeletalMeshComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWMeshComponentBase`](WoWMeshComponentBase.md)

## ApplyAnimationGraph

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Apply a Lua-driven animation graph to this skeletal mesh component. Returns the animation graph instance for parameter control. Note: the previous animation state is NOT automatically recorded/restored — the caller is responsible for any restore (re-apply a snapshot graph, or use PlayAnimation to rebuild).

**Parameters**

- `graphAsset` · `AnimationGraphPreset` Exported animation instance preset ID stored in the map's GameParameter data (not a CustomAssetKey).

**Returns**

- `result` · `WoWCreativeLuaAnimGraphInstance` The applied animation graph instance, or nil on failure.

## ApplyTransformLocomotionGraph

**Runtime** · Client

**Mode** · METHOD

**Has override**

Not publicly available. Apply the script-package transform locomotion graph to the current swapped character mesh.

**Parameters**

- `graphTable` · `table` Graph built by EnvLua.Common.TransformLocomotionGraph.

**Returns**

- `result` · `WoWCreativeLuaAnimGraphInstance` Applied instance, or nil when rejected.

## GetBoneIndex

**Runtime** · Server, Client

**Mode** · METHOD

Get the index of a bone by name. Returns -1 if not found.

**Parameters**

- `BoneName` · `string` The name of the bone.

## GetBoneName

**Runtime** · Server, Client

**Mode** · METHOD

Get the name of a bone by index.

**Parameters**

- `BoneIndex` · `integer` The index of the bone.

## GetPlayRate

**Runtime** · Server, Client

**Mode** · METHOD

Get the play rate of the current animation.

## GetSocketBoneName

**Runtime** · Server, Client

**Mode** · METHOD

Get the bone name associated with a socket.

**Parameters**

- `InSocketName` · `string` The name of the socket.

## GetSocketTransform

**Runtime** · Server, Client

**Mode** · METHOD

Get socket transform on this skeletal mesh component.

**Parameters**

- `InSocketName` · `string` The socket name.
- `TransformSpace` · `integer` Optional transform space enum value.

**Returns**

- `Transform` · `FTransform` Socket transform.

## PlayAnimation

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Play an animation on this skeletal mesh component. Accepts a UAnimationAsset or a PresetID (string/number).

**Parameters**

- `Anim` · `ModelPreset` UAnimationAsset, or PresetID (official small number / custom HashID as string or number).
- `bLooping` · `boolean` Forwarded to the project animation subsystem for PresetIDs. The legacy fallback ignores this flag: single-node playback always loops, while other modes use a montage. UAnimationAsset playback forwards the flag to native PlayAnimation.

## RemoveAnimationGraph

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Unload the currently applied Lua animation graph (clear graph data and null the anim instance). Does NOT restore the previous animation — the caller must re-apply a graph or use PlayAnimation to rebuild. Returns true if a graph was applied and unloaded.

**Returns**

- `result` · `boolean` True if a graph was applied and has been unloaded.

## SetBasicLoopAnim

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the Loop slot animation. Behavior by drive mode: SingleAnimation=PlayAnim loop; AnimationInstance+AnimBP=switch Loop slot; AnimationInstance+Graph=override the current graph with the BasicLoopAnim template (100001) then set the Loop animation. Syncs via replicated snapshot fields.

**Parameters**

- `Anim` · `ModelPreset` Animation PresetID (string/number). Official small number or custom HashID.

## SetPlayRate

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the play rate of the current animation.

**Parameters**

- `Rate` · `number` The new play rate.

## SetSkeletalMesh

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the skeletal mesh used by this component. Accepts a USkeletalMesh asset or a PresetID (string/number).

**Parameters**

- `Mesh` · `ModelPreset` USkeletalMesh asset, or PresetID (official small number / custom HashID as string or number).
