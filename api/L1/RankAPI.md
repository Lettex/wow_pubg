# RankAPI

RankAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/RankAPI)

**Runtime** · Server

**Group** · Data / Variables

## AddRankUpdateCallback

**Runtime** · Server

**Mode** · METHOD

Register a callback that is invoked after RefreshRank updates a leaderboard.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type.
- `Callback` · `function` Callback signature: callback(rankType, data).

**Returns**

- `result` · `boolean` true if callback registration succeeds; otherwise false.

## ClearRank

**Runtime** · Server

**Mode** · METHOD

Clear the entire leaderboard of the specified type.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type to clear.

**Returns**

- `result` · `boolean` true if the request is accepted; otherwise false.

## GetPlayerRank

**Runtime** · Server

**Mode** · METHOD

Get the rank of the specified player in the given leaderboard type.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `RankType` · `Enum_CustomRank` The leaderboard type.

**Returns**

- `result` · `number` The player's rank (starting from 1), or 0 if not on the leaderboard.

## GetPlayerScore

**Runtime** · Server

**Mode** · METHOD

Get the player's submitted score for the specified leaderboard type.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to query.
- `RankType` · `Enum_CustomRank` The leaderboard type.

**Returns**

- `result` · `number` The player's score, or 0 if no score has been submitted.

## GetRankByRankRange

**Runtime** · Server

**Mode** · METHOD

Get rank entries by rank range.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type.
- `StartRank` · `number` Start rank, inclusive and 1-based.
- `EndRank` · `number` End rank, inclusive.
- `Ascending` · `boolean|nil` Whether lower score ranks first. Defaults to false.

**Returns**

- `result` · `table` A list of rank entries, each containing { Name, Value, Rank } from current snapshot.

## GetRankByScoreRange

**Runtime** · Server

**Mode** · METHOD

Get rank entries by score range.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type.
- `MinScore` · `number` Minimum score, inclusive.
- `MaxScore` · `number` Maximum score, inclusive.
- `Ascending` · `boolean|nil` Whether lower score ranks first. Defaults to false.

**Returns**

- `result` · `table` A list of rank entries, each containing { Name, Value, Rank } from current snapshot.

## GetTopN

**Runtime** · Server

**Mode** · METHOD

Get the top N players for the specified leaderboard type. Returns all entries if N is not provided.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type.
- `N` · `number|nil` Maximum number of entries to return. Returns all if nil.

**Returns**

- `result` · `table` A list of rank entries, each containing { Name, Value }.

## GetTopNByTypes

**Runtime** · Server

**Mode** · METHOD

Get top N entries for multiple leaderboard types.

**Parameters**

- `RankTypeList` · `table` List of Enum_CustomRank values.
- `N` · `number|nil` Maximum number of entries per leaderboard. Defaults to all snapshot entries.

**Returns**

- `result` · `table` A map keyed by RankType, each value is a list of { Name, Value }.

## RefreshRank

**Runtime** · Server

**Mode** · METHOD

Actively refresh one leaderboard. Registered callbacks are invoked after fresh data arrives.

**Parameters**

- `RankType` · `Enum_CustomRank` The leaderboard type.

**Returns**

- `result` · `boolean` true if refresh request is accepted; otherwise false.

## RemovePlayer

**Runtime** · Server

**Mode** · METHOD

Remove the specified player's data from one leaderboard.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose rank data will be removed.
- `RankType` · `Enum_CustomRank` The leaderboard type.

**Returns**

- `result` · `boolean` true if the request is accepted or the player is already absent; otherwise false.

## SubmitScore

**Runtime** · Server

**Mode** · METHOD

Submit the player's score for the specified leaderboard type. Overwrites the previous value.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose score is being submitted.
- `RankType` · `Enum_CustomRank` The leaderboard type.
- `Value` · `number` The score value to submit.
