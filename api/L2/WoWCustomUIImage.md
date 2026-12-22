# WoWCustomUIImage

WoWCustomImage wrapper - sandbox OOP wrapper for image widget control

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomUIImage)

**Runtime** · Server

**Group** · UI Widgets

**Extends** · [`WoWCustomUIWidget`](WoWCustomUIWidget.md)

## SetImageColor

**Runtime** · Server

**Mode** · METHOD

Set widget image color

**Parameters**

- `Color` · `table` Color value {X=R, Y=G, Z=B}, each component range 0.0~1.0

## SetImageContent

**Runtime** · Server

**Mode** · METHOD

Set widget image by ImageID

**Parameters**

- `ImageID` · `int` Image resource ID

## SetImageContentByAvatarImageID

**Runtime** · Server

**Mode** · METHOD

Set widget image by an opaque AvatarImageID. The token is resolved to a friend or in-match player avatar URL server-side; UGC scripts never see the raw URL. Invalid tokens are silently ignored.

**Parameters**

- `AvatarImageID` · `int` Opaque avatar image token from FriendAPI (FriendDetailData.avatarImageID) or PlayerAPI.GetPlayerAvatarImageID.
