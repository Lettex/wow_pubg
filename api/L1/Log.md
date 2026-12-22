# Log

Log visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/Log)

**Runtime** · Server, Client

**Group** · Tools / Math

## Error

**Runtime** · Server, Client

**Mode** · METHOD

Display an error message in the historical log.

**Parameters**

- `Content` · `string` Message content.

## Info

**Runtime** · Server, Client

**Mode** · METHOD

Display an info message in the historical log.

**Parameters**

- `Content` · `string` Message content.

## SendBattlePopupMessage

**Runtime** · Server, Client

**Mode** · METHOD

Send a popup message to the player's screen.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to send the message to. On client, the argument is ignored and sent to local player.
- `Content` · `string` Message content.
- `Duration` · `number` Optional. Popup display duration in seconds. If nil, use the client default.

## SendQuickMenuMessage

**Runtime** · Server, Client

**Mode** · METHOD

Send a message to the player's chat window.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to send the message to. On client, the argument is ignored and sent to local player.
- `Content` · `string` Message content.

## Warning

**Runtime** · Server, Client

**Mode** · METHOD

Display a warning message in the historical log.

**Parameters**

- `Content` · `string` Message content.
