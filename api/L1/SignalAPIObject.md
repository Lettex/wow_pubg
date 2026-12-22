# SignalAPIObject

SignalAPIObject visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/SignalAPIObject)

**Runtime** · Server

**Group** · Signal / Device

## DoSignalFunction

**Runtime** · Server

**Mode** · METHOD

Select a gameplay device on the field and execute the specified action.

**Parameters**

- `SignalUUID` · `number` The device signal instance UUID (not an EEntityType entity).
- `FunctionName` · `string` The action name to execute.
- `TriggerPlayerState` · `WoWPlayerStateBase` The triggering player.

**Returns**

- `result` · `InstanceId` uint of the created object. A value greater than 0 indicates successful creation
