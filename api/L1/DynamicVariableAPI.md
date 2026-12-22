# DynamicVariableAPI

DynamicVariableAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/DynamicVariableAPI)

**Runtime** · Server, Client

**Group** · Data / Variables

## GetObjectDynamicVarValue

**Runtime** · Server

**Mode** · METHOD

Get custom property value from object.

**Parameters**

- `UObject` · `WoWObjectBase` The object to operate on.
- `VariableName` · `string` The variable name to query.

## RemoveObjectDynamicVariable

**Runtime** · Server

**Mode** · METHOD

Remove custom property from object.

**Parameters**

- `Object` · `WoWObjectBase` The object to operate on.
- `VariableName` · `Optional` parameter. If not provided, all attributes will be removed. If provided, only the specified attribute will be removed.

## SetObjectDynamicVarValue

**Runtime** · Server

**Mode** · METHOD

Set a custom property for an object.

**Parameters**

- `UObject` · `WoWObjectBase` The object to operate on.
- `VariableName` · `string` The variable name to set.
- `NewValue` · `any` The value to set.
