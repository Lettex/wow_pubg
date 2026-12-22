# FriendDetailData

Friend detail data. Plain Lua table describing a single friend entry, returned as element type by FriendAPI list/detail queries. The raw avatar URL is intentionally NOT exposed; use `avatarImageID` (an opaque numeric token) together with CreativeCustomImageOOPClass:SetImageContentByAvatarImageID to render the avatar.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/FriendDetailData)

**Runtime** · Server

**Group** · DataTypes

## Fields

### `avatarImageID` · `number`

**Runtime** · Server

**Mode** · READ_ONLY

Opaque image token for avatar rendering (0 if unavailable). Pass to CreativeCustomImageOOPClass:SetImageContentByAvatarImageID

### `name` · `string`

**Runtime** · Server

**Mode** · READ_ONLY

Friend nickname.

### `online` · `number`

**Runtime** · Server

**Mode** · READ_ONLY

Online state: 1=online, 0=offline.

### `remark` · `string`

**Runtime** · Server

**Mode** · READ_ONLY

Remark name set by the querying player. Empty string if none.

### `teamState` · `number`

**Runtime** · Server

**Mode** · READ_ONLY

Team / activity state. 0=idle, 1=teaming, 2=in-game, 3=in-room, 4=spectating, 5=open-to-play, 6=busy, 7=invisible, 8=stranger-DND.

### `uid` · `number`

**Runtime** · Server

**Mode** · READ_ONLY

Friend uid.
