# InstanceAPI

InstanceAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/InstanceAPI)

**Runtime** · Server

**Group** · Scene / Environment

## ActivateLogicInstance

**Runtime** · Server

**Mode** · METHOD

Used to trigger the full activation flow (_FirstActive → _Active) after dynamic creation.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID.

**Returns**

- `result` · `boolean` True if activation succeeded; false if already active, invalid UUID, or GameObject not found.

## CallLogicInstanceMethod

**Runtime** · Server

**Mode** · METHOD

Calls a specified method on a logic instance with the given player trigger.

**Parameters**

- `InstanceUUID` · `number` The logic instance UUID (not an EEntityType entity).
- `FunctionName` · `string` The name of the method to call on the logic instance.
- `TriggerPlayerUUID` · `number` The player UUID to trigger the method.

## CreateGroupInstance

**Runtime** · Server

**Mode** · METHOD

Exposed method Create Group Instance.

**Parameters**

- `AssetKey` · `CreativeAssetKey` Of The prefab preset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Location` · `FVector` The spawn position.
- `Rotation` · `FRotator` The spawn rotation.
- `Scale` · `FVector` The spawn scale.

**Returns**

- `result` · `number` The created root instance of the prefab.

## CreateInstance

**Runtime** · Server

**Mode** · METHOD

Create a specified component at a specified location.

**Parameters**

- `AssetEnum` · `CreativeAsset` The component preset ID. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `Location` · `FVector` The spawn position.
- `Rotation` · `FRotator` The spawn rotation.
- `Scale` · `FVector` The spawn scale.

**Returns**

- `result` · `number` The created instance.

## DeactivateLogicInstance

**Runtime** · Server

**Mode** · METHOD

This controls runtime behavior (Active framework level), independent of SetLogicInstanceProp config-layer control.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID.

**Returns**

- `result` · `boolean` True if deactivation succeeded or already inactive; false if invalid UUID or GameObject not found.

## DelayRemoveInstance

**Runtime** · Server

**Mode** · METHOD

Destroy the specified component instance after a specified delay.

**Parameters**

- `InstanceUUID` · `number` The widget instance UUID (not an EEntityType entity).
- `Delay` · `number` The delay time in seconds before removal.

## DuplicateInstance

**Runtime** · Server

**Mode** · METHOD

Duplicate an existing component with all properties unchanged, creating it at the specified location.

**Parameters**

- `UObject` · `number` The instance to duplicate.
- `Location` · `FVector` The spawn position for the duplicate.
- `Rotation` · `FRotator` The spawn rotation for the duplicate.

**Returns**

- `result` · `number` The duplicated instance.

## EnableInstanceCollision

**Runtime** · Server

**Mode** · METHOD

Enable or disable physics collision for a component instance.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to set.
- `bIsEnable` · `boolean` Whether to enable collision.

## FindAllChildByName

**Runtime** · Server

**Mode** · METHOD

Find all descendants of the specified instance whose display name matches the given name.

**Parameters**

- `UObject` · `number` The instance UUID to search under.
- `Name` · `string` The instance name to match.

**Returns**

- `result` · `number[]` List of matched descendant instance UUIDs.

## FindAllInstanceByName

**Runtime** · Server

**Mode** · METHOD

Find all instances in the current scene whose display name matches the given name.

**Parameters**

- `Name` · `string` The instance name to match.

**Returns**

- `result` · `number[]` List of matched instance UUIDs.

## GetActorByLogicInstance

**Runtime** · Server

**Mode** · METHOD

Returns nil when the logic instance is not a spawner type, or when the spawned Actor is invalid.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID (not an EEntityType entity).

**Returns**

- `result` · `UObject|nil` Actor The dynamically spawned Actor, or nil when unavailable.

## GetActorsByLogicInstance

**Runtime** · Server

**Mode** · METHOD

Similar to GetActorByLogicInstance but returns all spawned Actor UUIDs as a table list.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID (not an EEntityType entity).

**Returns**

- `result` · `table|nil` UUIDs A table list of spawned Actor, or nil when unavailable.

## GetAllBuildingInstanceUUIDList

**Runtime** · Server

**Mode** · METHOD

Get all building instance UUIDs from the instance tree.

**Returns**

- `result` · `number[]` List of all building instance UUIDs.

## GetAllChildren

**Runtime** · Server

**Mode** · METHOD

Get all descendants (all levels) of the specified instance.

**Parameters**

- `UObject` · `number` The instance UUID to query.

**Returns**

- `result` · `number[]` List of all descendant instance UUIDs.

## GetAssetEnum

**Runtime** · Server

**Mode** · METHOD

Get the component preset ID for a specified component instance.

**Parameters**

- `InstanceUUID` · `number` The widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `CreativeAsset` The component preset ID.

## GetDirectChildren

**Runtime** · Server

**Mode** · METHOD

Get the direct children (next level only) of the specified instance.

**Parameters**

- `UObject` · `number` The instance UUID to query.

**Returns**

- `result` · `number[]` List of direct child instance UUIDs.

## GetDirectParent

**Runtime** · Server

**Mode** · METHOD

Get the direct parent of the specified instance.

**Parameters**

- `UObject` · `number` The instance UUID to query.

**Returns**

- `result` · `number|nil` The direct parent instance UUID, or nil when it has no parent.

## GetInstanceInBox

**Runtime** · Server

**Mode** · METHOD

Get components of a specified type within a rectangular area.

**Parameters**

- `Center` · `FVector` The center of the rectangular area.
- `Length` · `number` The length of the area.
- `Width` · `number` The width of the area.
- `Height` · `number` The height of the area.
- `AssetEnum` · `CreativeAsset` The component preset ID.

**Returns**

- `result` · `number[]` List of instances in the area.

## GetInstanceInSphere

**Runtime** · Server

**Mode** · METHOD

Get components of a specified type within a spherical area.

**Parameters**

- `Center` · `FVector` The center of the spherical area.
- `Radius` · `number` The radius of the sphere.
- `AssetEnum` · `CreativeAsset` The component preset ID.

**Returns**

- `result` · `number[]` List of instances in the sphere.

## GetInstanceInWorld

**Runtime** · Server

**Mode** · METHOD

Get all components of a specified preset in the game world.

**Parameters**

- `AssetEnum` · `CreativeAsset` The component preset ID.

**Returns**

- `result` · `number[]` List of all instances matching the preset.

## GetInstanceLocation

**Runtime** · Server

**Mode** · METHOD

Get the location of a component instance.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to query.

**Returns**

- `result` · `FVector` The location of the component.

## GetInstanceRotation

**Runtime** · Server

**Mode** · METHOD

Get the rotation of a component instance.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to query.

**Returns**

- `result` · `FRotator` The rotation of the component.

## GetInstanceScale

**Runtime** · Server

**Mode** · METHOD

Get the scale of a component instance.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to query.

**Returns**

- `result` · `FVector` The scale factor of the component.

## GetLogicInstanceAllProps

**Runtime** · Server

**Mode** · METHOD

results into a table keyed by KeyName. Keys whose value is nil are skipped.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID (not an EEntityType entity).
- `DeviceName` · `string` The device name (e.g. "SelectorDevice"), matching the json file name.

**Returns**

- `result` · `table|nil` Props A table of { KeyName = ParamValue }, or nil when validation fails.

## GetLogicInstanceProp

**Runtime** · Server

**Mode** · METHOD

with value == true are valid), then reads the value via InstanceManager:GetInstanceValue.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID (not an EEntityType entity).
- `ParamKey` · `string` The parameter key formatted as "DeviceName.KeyName" (e.g. "SelectorDevice.TeamID").

**Returns**

- `result` · `any|nil` Value The parameter value from InstanceManager, or nil when validation/read fails.
- `result` · `number` ErrorCode CreativeGlobalDefine.Enum_DeviceParamErrorType.

## GetRootParent

**Runtime** · Server

**Mode** · METHOD

the instance itself is returned.

**Parameters**

- `UObject` · `number` The instance UUID to query.

**Returns**

- `result` · `number|nil` The root parent instance UUID.

## GetTimerRemoveInstance

**Runtime** · Server

**Mode** · METHOD

Get the remaining time before the target component is destroyed.

**Parameters**

- `InstanceUUID` · `number` The widget instance UUID (not an EEntityType entity).

**Returns**

- `result` · `number` The remaining time in seconds, or -1 if no timer exists.

## GetWaterAreaSize

**Runtime** · Server

**Mode** · METHOD

Get the water area size (Length/Width/Height) of a water area instance.

**Parameters**

- `UObject` · `WoWObjectBase` The water area instance UUID.

**Returns**

- `result` · `number` Length The water area length.
- `result` · `number` Width The water area width.
- `result` · `number` Height The water area height.

## IsLogicInstanceActivated

**Runtime** · Server

**Mode** · METHOD

Query whether a logic instance is currently activated.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID.

**Returns**

- `result` · `boolean` True if the instance is active; false if inactive, invalid UUID, or GameObject not found.

## IsSameAssetEnum

**Runtime** · Server

**Mode** · METHOD

Determine whether two component instances share the same preset type.

**Parameters**

- `InstanceUUIDa` · `number` The first instance UUID (not an EEntityType entity).
- `InstanceUUIDb` · `number` The second instance UUID (not an EEntityType entity).

**Returns**

- `result` · `boolean` Whether both instances have the same preset type.

## IsTargetAssetEnum

**Runtime** · Server

**Mode** · METHOD

Determine whether a component instance matches the specified preset type.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to check.
- `AssetEnum` · `CreativeAsset` The component preset ID to compare.

**Returns**

- `result` · `boolean` Whether the instance matches the specified preset type.

## RemoveInstance

**Runtime** · Server

**Mode** · METHOD

Remove the specified component instance. Note: Please do not care about the return value.

**Parameters**

- `InstanceUUID` · `number` The widget instance UUID (not an EEntityType entity).

## RestartLogicInstance

**Runtime** · Server

**Mode** · METHOD

Resets the _bIsFirstActive flag so that the subsequent activation triggers _FirstActive.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID.

**Returns**

- `result` · `boolean` True if restart succeeded; false if invalid UUID or GameObject not found.

## SetInstanceDrag

**Runtime** · Server

**Mode** · METHOD

Set the instance as draggable or clickable. When NewDragType is nil, only clickability is set; if draggable is set, it is also clickable.

**Parameters**

- `UObject` · `WoWObjectBase` The instance to set.
- `bCanDragOrClick` · `boolean` Whether the instance can be dragged or clicked.
- `NewDragType` · `number` Set drag type, refer to CreativeDeviceDragDefine.Enum_DragType.

## SetInstanceLocation

**Runtime** · Server

**Mode** · METHOD

Move a component instance to the specified location.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to set.
- `Location` · `FVector` The target location.

## SetInstanceRotation

**Runtime** · Server

**Mode** · METHOD

Set the rotation of a component instance.

**Parameters**

- `UObject` · `WoWObjectBase` The instance UUID to set.
- `Rotation` · `FRotator` The target rotation.

## SetInstanceScale

**Runtime** · Server

**Mode** · METHOD

Set the scale of a component instance.

**Parameters**

- `InstanceUUID` · `number` The component instance UUID (not an EEntityType entity).
- `Scale` · `FVector` The target scale factor.

## SetLogicInstanceProp

**Runtime** · Server

**Mode** · METHOD

which updates the InstanceManager data and registers the change for DS sync.

**Parameters**

- `InstanceUUID` · `CreativeInstance` The logic instance UUID (not an EEntityType entity).
- `ParamKey` · `string` The parameter key formatted as "DeviceName.KeyName" (e.g. "SelectorDevice.TeamID").
- `ParamValue` · `any` The new value for the parameter.

**Returns**

- `result` · `boolean` ok Whether the value was written.
- `result` · `number` ErrorCode CreativeGlobalDefine.Enum_DeviceParamErrorType.

## SetWaterAreaSize

**Runtime** · Server

**Mode** · METHOD

Set the water area size (Length/Width/Height) of a water instance.

**Parameters**

- `UObject` · `WoWObjectBase` The water instance UUID.
- `Length` · `number` The water length, integer, range 1~100.
- `Width` · `number` The water width, integer, range 1~100.
- `Height` · `number` The water height, integer, range 1~100.

## ToggleInstanceVisible

**Runtime** · Server

**Mode** · METHOD

Set the visibility of a component instance.

**Parameters**

- `InstanceUUID` · `number` The component instance UUID (not an EEntityType entity).
- `bIsVisible` · `boolean` Whether the component is visible.
