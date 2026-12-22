# DeviceAPI

DeviceAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/DeviceAPI)

**Runtime** · Server

**Group** · Signal / Device

## GetDeviceDirection

**Runtime** · Server

**Mode** · METHOD

Get the direction of a gameplay device.

**Parameters**

- `DeviceUUID` · `CreativeInstance` The device instance UUID (not an EEntityType entity).

**Returns**

- `result` · `FVector` The direction vector of the gameplay device.

## GetDevicePosition

**Runtime** · Server

**Mode** · METHOD

Get the position of a gameplay device.

**Parameters**

- `DeviceUUID` · `CreativeInstance` The device instance UUID (not an EEntityType entity).

**Returns**

- `result` · `FVector` The position of the gameplay device.

## ModifySelectorDeviceParam

**Runtime** · Server

**Mode** · METHOD

Modify the parameters of a selector device option.

**Parameters**

- `OwnerPlayerState` · `WoWPlayerStateBase` The triggering player.
- `DeviceUUID` · `CreativeInstance` The device instance UUID (not an EEntityType entity).
- `OptIndex` · `number` The device parameter index.
- `Icon` · `number` The icon enum value. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `IconColor` · `number` The icon color enum value.
- `Title` · `string` The option title text.
- `TitleTextColor` · `number` The title text color enum value.
- `Desc` · `string` The option description text.
- `DescTextColor` · `number` The description text color enum value.

## TriggerSelectorDevice

**Runtime** · Server

**Mode** · METHOD

Trigger a selector device for a player.

**Parameters**

- `OwnerPlayerState` · `WoWPlayerStateBase` The triggering player.
- `DeviceUUID` · `CreativeInstance` The device instance UUID (not an EEntityType entity).
