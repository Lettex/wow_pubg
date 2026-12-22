# FriendAPI

FriendAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/FriendAPI)

**Runtime** · Server

**Group** · Scene / Environment

## AddFriend

**Runtime** · Server

**Mode** · METHOD

ErrCode: string|nil - "invalid_uid"/"cannot_add_self"/"already_friend"/"already_pending"/"too_frequent"/"timeout"/"logic_unavailable"; nil on success.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `Uid` · `number` The target player uid.
- `Msg` · `string|nil` The apply message.
- `Callback` · `function|nil` The result callback, signature function(bSuccess, ErrCode).

## GetFriendDetail

**Runtime** · Server

**Mode** · METHOD

Returns nil when uid is invalid / not friend / cache not filled yet.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `Uid` · `number` The friend uid.

**Returns**

- `result` · `table|nil` FriendDetailData

## GetFriendDetailList

**Runtime** · Server

**Mode** · METHOD

teamState(number)        - team state enum: 0=idle 1=teaming 2=in-game 3=in-room 4=spectating 5=open-to-play 6=busy 7=invisible 8=stranger-DND.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `UidList` · `number[]` The friend uid list.

**Returns**

- `result` · `table` FriendDetailData[]

## GetFriendListByPage

**Runtime** · Server

**Mode** · METHOD

Returns an empty page result when the cache has not been filled yet or the player/feature is unavailable.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `Page` · `number` The page number (starts from 1).
- `PageSize` · `number|nil` The page size (default 20, capped at 50).
- `FriendType` · `number|nil` Reserved, currently only All is supported by the cached path (default 0=All).

**Returns**

- `result` · `table` FriendPageData { items, total, page, pageSize, hasMore }

## GetOnlineFriendList

**Runtime** · Server

**Mode** · METHOD

teamState(number)        - team state enum: 0=idle 1=teaming 2=in-game 3=in-room 4=spectating 5=open-to-play 6=busy 7=invisible 8=stranger-DND.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.

**Returns**

- `result` · `table` FriendDetailData[]

## InviteFriend

**Runtime** · Server

**Mode** · METHOD

ErrCode: string|nil - "invalid_uid"/"cannot_invite_self"/"not_friend"/"already_pending"/"too_frequent"/"timeout"/"send_failed"/"logic_unavailable"/<server-err-string>; nil on success.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `Uid` · `number` The target friend uid.
- `Callback` · `function|nil` The result callback, signature function(bSuccess, ErrCode).

## IsFriend

**Runtime** · Server

**Mode** · METHOD

Returns false when the cache has not been filled yet or params are invalid.

**Parameters**

- `PlayerUUID` · `number` The player to query. Accepts either a PlayerState UUID or a raw player UID.
- `TargetUid` · `number` The target player uid to check.

**Returns**

- `result` · `boolean` bIsFriend

## RefreshFriendList

**Runtime** · Server

**Mode** · METHOD

Fire-and-forget: no callback. After a short interval the DS-side cache will reflect the latest data.

**Parameters**

- `PlayerUUID` · `number` The player whose friend list cache will be refreshed. Accepts either a PlayerState UUID or a raw player UID.
