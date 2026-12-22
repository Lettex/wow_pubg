# Events

## PlayerBorn

Triggered when a player character is created at a spawn point (only once when first entering DS).

**Event ID** · `10000`

**Event API** · `L1EventAPI`

**Group** · Player Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who was born.
- `TeamID` · `int` The team ID of the player.
- `InstanceID` · `number` The instance ID of the spawn device (not an EEntityType entity).

## PlayerRevive

Triggered when a player character revives.

**Event ID** · `10001`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who revived.
- `TeamID` · `int` The team ID of the player.

## PawnRevive_New

Triggered when any character (player or armed AI) is created/revived, with optional listening for fake players.

**Event ID** · `10004`

**Event API** · `L1EventAPI`

**Listener parameters**

- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).
- `bListenFake` · `bool|nil` Whether to also trigger for fake players (armed AI). Default false.

**Callback parameters**

- `CharacterUUID` · `int` The UUID of the character who was created/revived (PlayerState UUID for real players, ArmedAICharacter UUID for fake players).
- `TeamID` · `int` The team ID of the character.
- `bIsAI` · `bool` Whether the revived character is an armed AI (fake player).

## PlayerDie

Triggered when a player dies.

**Event ID** · `10002`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who died.

## PlayerReset

Triggered when a player is reset at the start of each round.

**Event ID** · `10003`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `Round` · `int` The current round number when the reset occurred.
- `PlayerState` · `WoWPlayerStateBase` The player who was reset.
- `TeamID` · `int` The team ID of the player.

## PlayerBeKilled

Triggered when a player character is killed.

**Event ID** · `10100`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `KillerPlayerState` · `WoWPlayerStateBase` The killer (player or armed AI).
- `VictimPlayerState` · `WoWPlayerStateBase` The player who was killed.

## PlayerKill

Triggered when a player kills another character.

**Event ID** · `10101`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The killer player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `KillerPlayerState` · `WoWPlayerStateBase` The player who performed the kill.
- `VictimObject` · `WoWObjectBase` The character that was killed.

## PlayerBeNearDeath

Triggered when a player is downed (knocked into near-death state).

**Event ID** · `10102`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `KillerPlayerState` · `WoWPlayerStateBase` The character that downed the player.
- `VictimPlayerState` · `WoWPlayerStateBase` The player who was downed.

## PlayerCausedNearDeath

Triggered when a player downs another character.

**Event ID** · `10103`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `KillerPlayerState` · `WoWPlayerStateBase` The player who performed the down.
- `VictimObject` · `WoWObjectBase` The character that was downed.

## PlayerBeKilledByPlayer

Triggered when a player is killed by another player character.

**Event ID** · `10104`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The victim player to listen (nil or 0 means all players).

**Callback parameters**

- `KillerPlayerState` · `WoWPlayerStateBase` The player who performed the kill.
- `VictimPlayerState` · `WoWPlayerStateBase` The player who was killed.

## PlayerBeHurt

Triggered when a player receives damage.

**Event ID** · `10200`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `TakePlayerState` · `WoWPlayerStateBase` The player who received damage.
- `DamageCauserObject` · `WoWObjectBase` The character that caused the damage.
- `DamageValue` · `number` The damage amount dealt.

## PlayerCausedHurt

Triggered when a player causes damage to another character.

**Event ID** · `10201`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `DamagePlayerState` · `WoWPlayerStateBase` The player who caused the damage.
- `VictimObject` · `WoWObjectBase` The character that received the damage.
- `DamageValue` · `number` The damage amount dealt.

## PlayerBeFatalHurt

Triggered when a player receives fatal damage (the hit that kills them).

**Event ID** · `10202`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `TakePlayerState` · `WoWPlayerStateBase` The player who received fatal damage.
- `DamageValue` · `number` The fatal damage amount dealt.
- `DamageCauserObject` · `WoWObjectBase` The character that caused the fatal damage.

## PlayerCharacterActions

Triggered when a player character enters a specified action state.

**Event ID** · `10300`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `UGCLuaPawnState` · `int|nil` The action state to filter (nil or "" means all action states).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who entered the action state.
- `UGCLuaPawnState` · `int` The action state value (Enum_UGCLuaPawnState).

## PlayerNativeButtonPressed

Triggered when a player presses a native button (Attack/Jump/Prone/Stand/Crouch/Skill etc.)).

**Event ID** · `10301`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil means all players).
- `ButtonType` · `Enum_GameplayButtonType|nil` The button type to filter (nil or "" means all button types). See Enum_GameplayButtonType.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who pressed the button.
- `ButtonType` · `Enum_GameplayButtonType`

## PlayerNativeButtonReleased

Triggered when a player releases a native button (Attack/Jump/Prone/Stand/Crouch/Skill etc.).

**Event ID** · `10302`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil means all players).
- `ButtonType` · `int|nil` The button type to filter (nil or "" means all button types). See Enum_GameplayButtonType.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who released the button.
- `ButtonType` · `Enum_GameplayButtonType`

## PlayerJoystickMoveForward

[Client Only] Triggered when a player pushes the joystick forward/backward.

**Event ID** · `10303`

**Event API** · `L1EventAPI`

**Callback parameters**

- `Rate` · `float` The forward/backward push rate (typically -1.0 ~ 1.0).

## PlayerJoystickMoveRight

[Client Only] Triggered when a player pushes the joystick left/right.

**Event ID** · `10304`

**Event API** · `L1EventAPI`

**Callback parameters**

- `Rate` · `float` The left/right push rate (typically -1.0 ~ 1.0).

## PlayerTouchScreenPressed

[Client Only] Triggered when a player presses (touches down) on the screen. This event has a lower priority than joystick input and will not be triggered while the player is operating the joystick.

**Event ID** · `10305`

**Event API** · `L1EventAPI`

**Callback parameters**

- `TouchIndex` · `ETouchIndex` The touch finger index.
- `Loc` · `FVector` The screen location where the touch occurred.

## PlayerTouchScreenMoved

[Client Only] Triggered when a player slides (moves) a finger on the screen. This event has a lower priority than joystick input and will not be triggered while the player is operating the joystick.

**Event ID** · `10306`

**Event API** · `L1EventAPI`

**Callback parameters**

- `TouchIndex` · `ETouchIndex` The touch finger index.
- `Loc` · `FVector` The current screen location of the sliding touch.

## PlayerTouchScreenReleased

[Client Only] Triggered when a player releases (touches up) from the screen. This event has a lower priority than joystick input and will not be triggered while the player is operating the joystick.

**Event ID** · `10307`

**Event API** · `L1EventAPI`

**Callback parameters**

- `TouchIndex` · `ETouchIndex` The touch finger index.

## PlayerAddBuff

Triggered when a buff is added to a player.

**Event ID** · `10400`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who received the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## PlayerRemoveBuff

Triggered when a buff is removed from a player.

**Event ID** · `10401`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who lost the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## PlayerIntegralChange

Triggered when a player's score (integral) changes.

**Event ID** · `10500`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose score changed.
- `TeamID` · `int` The team ID of the player.
- `Score` · `int` The new score value.

## PlayerLevelUp

Triggered when a player levels up.

**Event ID** · `10501`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who leveled up.
- `TeamID` · `int` The team ID of the player.
- `Level` · `int` The new level value.

## PlayerAddExp

Triggered when a player gains experience points.

**Event ID** · `10502`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who gained experience.
- `TeamID` · `int` The team ID of the player.
- `ExpValue` · `int` The amount of experience gained.

## PlayerAttachedToVehicle

Triggered when a player gets into a vehicle.

**Event ID** · `10600`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who entered the vehicle.
- `VehicleCharacter` · `WoWActorBase` The vehicle that was entered.

## PlayerDetachedFromVehicle

Triggered when a player exits a vehicle.

**Event ID** · `10601`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who exited the vehicle.
- `VehicleCharacter` · `WoWActorBase` The vehicle that was exited.

## PlayerCollision

Triggered when a player character collides with a specified device component.

**Event ID** · `10602`

**Event API** · `L1EventAPI`

**Listener parameters**

- `InstanceID` · `number` The instance ID of the device component to listen (not an EEntityType entity).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who collided.

## BuffAdded

Triggered when any buff is added to any character (player, monster, or armed AI).

**Event ID** · `10700`

**Event API** · `L1EventAPI`

**Listener parameters**

- `CharacterObject` · `WoWObjectBase|nil` The character to listen (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that gained the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

**Notes**

- Aggregates: PlayerAddBuff, MonsterBuffAdded, FakePlayerBuffAdded

## BuffRemoved

Triggered when any buff is removed from any character (player, monster, or armed AI).

**Event ID** · `10701`

**Event API** · `L1EventAPI`

**Listener parameters**

- `CharacterObject` · `WoWObjectBase|nil` The character to listen (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that lost the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

**Notes**

- Aggregates: PlayerRemoveBuff, MonsterBuffRemoved, FakePlayerBuffRemoved

## BuffTargetAdded

Triggered when a specific buff is added to any character (player, monster, or armed AI).

**Event ID** · `10702`

**Event API** · `L1EventAPI`

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that gained the specific buff.

**Notes**

- Aggregates: PlayerAddBuff (filtered), MonsterBuffTargetAdded, FakePlayerBuffTargetAdded

## BuffTargetRemoved

Triggered when a specific buff is removed from any character (player, monster, or armed AI).

**Event ID** · `10703`

**Event API** · `L1EventAPI`

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that lost the specific buff.

**Notes**

- Aggregates: PlayerRemoveBuff (filtered), MonsterBuffTargetRemoved, FakePlayerBuffTargetRemoved

## CharacterStateChanged

[Client Only] Triggered when the local player's character state changes. Other players' changes are ignored. No listen parameters are required.

**Event ID** · `10704`

**Event API** · `L1EventAPI`

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The local player whose character state changed.
- `CharacterState` · `ExtraPlayerLiveState` The local player's new character state.

## GameProcessEvent

Triggered when a game flow node event fires (e.g., game start, round start, round end).

**Event ID** · `20000`

**Event API** · `L1EventAPI`

**Group** · Game Flow Related

**Listener parameters**

- `InstanceID` · `number` The instance ID of the game flow device (not an EEntityType entity).

**Callback parameters**

- `InstanceID` · `number` The instance ID of the game flow device (not an EEntityType entity).

## ObjectBroadcastEvent

Triggered when a gameplay device broadcasts an event signal.

**Event ID** · `20001`

**Event API** · `L1EventAPI`

**Listener parameters**

- `InstanceID` · `number` The instance ID of the device to listen (not an EEntityType entity).

**Callback parameters**

- `InstanceID` · `number` The instance ID of the device that broadcast the event (not an EEntityType entity).

## PlayerEnterGame

Triggered when a player enters the game session.

**Event ID** · `20002`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who entered the game.

## PlayerExitGame

Triggered when a player exits the game session.

**Event ID** · `20003`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who exited the game.
- `bIsEscape` · `boolean` The player is escape the game.

## GameOutcome

Triggered when a game round outcome (win/lose/draw) is generated for a team.

**Event ID** · `20004`

**Event API** · `L1EventAPI`

**Listener parameters**

- `OutcomeType` · `int` The outcome type to filter (0=Win, 1=Lose, 2=Draw).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `TeamID` · `int` The team ID that received the outcome.

## PlayerSelectItemFromDialog

Triggered when a player selects an item from a selector device dialog.

**Event ID** · `20005`

**Event API** · `L1EventAPI`

**Listener parameters**

- `InstanceID` · `number` The instance ID of the selector device (not an EEntityType entity).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who made the selection.
- `OptionIndex` · `int` The index of the selected option.
- `OptionTitle` · `string` The title of the selected option.
- `OptionDesc` · `string` The description of the selected option.

## SubjoinPlayerEnter

Triggered when a new player joins mid-game and is assigned to a team.

**Event ID** · `20006`

**Event API** · `L1EventAPI`

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who joined.
- `TeamID` · `int` The team ID assigned to the player.

## OnLoadingFinished

[Client Only] Triggered when the client Loading screen has fully closed and the game view is visible. Not dispatched in editor mode; IsLoadingFinished always returns true there.

**Event ID** · `20007`

**Event API** · `L1EventAPI`

## MonsterSpawned

Triggered when a monster is spawned.

**Event ID** · `30000`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterPreset` · `MonsterPreset|nil` The monster config ID to filter (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that was spawned.
- `SpawnRequestID` · `number` The spawn request ID (not an EEntityType entity).

## MonsterKilled

Triggered when a monster is killed.

**Event ID** · `30001`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterPreset` · `MonsterPreset|nil` The monster config ID to filter (nil means all monsters).
- `MonsterCharacter` · `WoWCharacterBase|nil` The specific monster to listen (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that was killed.
- `KillerObject` · `WoWObjectBase` The character that killed the monster.

## MonsterKnockDown

Triggered when a monster kills or downs another character.

**Event ID** · `30002`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to listen (nil means all monsters).

**Callback parameters**

- `VictimObject` · `WoWObjectBase` The character that was killed or downed.
- `MonsterCharacter` · `WoWCharacterBase` The monster that performed the kill.

## MonsterBeHurt

Triggered when a monster receives damage.

**Event ID** · `30003`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to listen (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that received damage.
- `DamageCauserObject` · `WoWObjectBase` The character that caused the damage.
- `DamageValue` · `number` The damage amount dealt.

## MonsterCausedHurt

Triggered when a monster causes damage to another character.

**Event ID** · `30004`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to listen (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that caused the damage.
- `VictimObject` · `WoWObjectBase` The character that received the damage.
- `DamageValue` · `number` The damage amount dealt.

## MonsterHitted

Triggered when a monster receives a physical collision hit.

**Event ID** · `30005`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterPreset` · `MonsterPreset` The monster config ID to filter.

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that received the hit.
- `CollidedObject` · `WoWObjectBase` The object that collided with the monster.

## MonsterBuffAdded

Triggered when any monster gains a buff.

**Event ID** · `30006`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to listen (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that gained the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## MonsterBuffRemoved

Triggered when any monster loses a buff.

**Event ID** · `30007`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to listen (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that lost the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## MonsterBuffTargetAdded

Triggered when a monster gains a specific buff.

**Event ID** · `30008`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to filter (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that gained the specific buff.

## MonsterBuffTargetRemoved

Triggered when a monster loses a specific buff.

**Event ID** · `30009`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `MonsterCharacter` · `WoWCharacterBase|nil` The monster to filter (nil means all monsters).

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster that lost the specific buff.

## MonsterLevelChanged

Triggered when a monster's level changes (also triggered on initialization).

**Event ID** · `30010`

**Event API** · `L1EventAPI`

**Group** · Monster Related

**Listener parameters**

- `CodePlanID` · `string` The code plan ID to filter.

**Callback parameters**

- `MonsterCharacter` · `WoWCharacterBase` The monster whose level changed.
- `Level` · `int` The new level value.

## ItemAdded

Triggered when an item is added to a player's inventory.

**Event ID** · `40000`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `ItemID` · `ItemPreset|nil` The item ID to filter (nil means all items).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who received the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## ItemUsed

Triggered when a player uses a consumable item.

**Event ID** · `40001`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who used the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## ItemEquiped

Triggered when a player equips a weapon or armor item.

**Event ID** · `40002`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who equipped the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## ItemUnequiped

Triggered when a player unequips a weapon or armor item.

**Event ID** · `40003`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who unequipped the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## ItemCreated

Triggered when an item entity is created in the world.

**Event ID** · `40004`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `ItemID` · `ItemPreset` The item configuration ID to filter.

**Callback parameters**

- `ItemObject` · `WoWActorBase` The item entity that was created.

## ItemEnterArea

Triggered when a player carrying a specific item enters a trigger area.

**Event ID** · `40005`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `ItemID` · `ItemPreset` The item ID that the player must be carrying.

**Callback parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area that was entered.

## ItemExitArea

Triggered when a player carrying a specific item exits a trigger area.

**Event ID** · `40006`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `ItemID` · `ItemPreset` The item ID that the player must be carrying.

**Callback parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area that was exited.

## ItemDropped

Triggered when a player manually drops an item.

**Event ID** · `40007`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `ItemID` · `ItemPreset|nil` The item ID to filter (nil means all items).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who dropped the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## ItemPickUp

Triggered when a player actively picks up an item from the ground.

**Event ID** · `40008`

**Event API** · `L1EventAPI`

**Group** · Item Related

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who picked up the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## SendMsg

Triggered when a player sends a chat message (team or global channel).

**Event ID** · `50000`

**Event API** · `L1EventAPI`

**Group** · Message Related

**Listener parameters**

- `MessageContent` · `string|nil` The message content to filter (nil means all messages).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who sent the message.
- `MessageContent` · `string` The content of the message.

## VehicleCollision

Triggered when a vehicle collides with a specified device component.

**Event ID** · `60000`

**Event API** · `L1EventAPI`

**Group** · Vehicle Related

**Listener parameters**

- `InstanceID` · `number` The instance ID of the device component to listen (not an EEntityType entity). Notice that, the ID is not the ID of vehicle UUID. It is the building that responses to the collision.

**Callback parameters**

- `VehicleCharacter` · `WoWActorBase` The vehicle that collided.

## TriggerAreaEnter

Triggered when any character (player, monster, armed AI, vehicle, or component) enters the specified trigger area.

**Event ID** · `70000`

**Event API** · `L1EventAPI`

**Group** · Logic Component Related

**Listener parameters**

- `TriggerAreaUUID` · `CreativeInstance` The trigger area to listen (0 means all areas).
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area that was entered.
- `CharacterObject` · `WoWObjectBase|WoWPlayerState` The character that entered the area.

## TriggerAreaLeave

Triggered when any character (player, monster, armed AI, vehicle, or component) leaves the specified trigger area.

**Event ID** · `70001`

**Event API** · `L1EventAPI`

**Group** · Logic Component Related

**Listener parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area to listen (0 means all areas).

**Callback parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area that was exited.
- `CharacterObject` · `WoWObjectBase|WoWPlayerState` The character that exited the area.

## TriggerAreaShot

Triggered when a trigger area is shot by a player or armed AI.

**Event ID** · `70002`

**Event API** · `L1EventAPI`

**Group** · Logic Component Related

**Listener parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area to listen (0 means all areas).

**Callback parameters**

- `TriggerAreaUUID` · `WoWActorBase` The trigger area that was shot.
- `ShooterObject` · `WoWObjectBase|WoWPlayerState` The character that shot the area.

## PickupAdded

Triggered when a pickup item is spawned in the world.

**Event ID** · `70003`

**Event API** · `L1EventAPI`

**Group** · Logic Component Related

**Listener parameters**

- `PickupPreset` · `PickupPreset|nil` The pickup preset to filter (nil means all pickups).

**Callback parameters**

- `PickupObject` · `WoWActorBase` The pickup item that was spawned.

## PickupBePicked

Triggered when a player picks up a pickup item.

**Event ID** · `70004`

**Event API** · `L1EventAPI`

**Group** · Logic Component Related

**Listener parameters**

- `PickupPreset` · `PickupPreset|nil` The pickup preset to filter (nil means all pickups).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who picked up the item.
- `PickupObject` · `WoWActorBase` The pickup item that was picked up.

## InstanceAdded

Triggered when a device component instance is created.

**Event ID** · `80000`

**Event API** · `L1EventAPI`

**Group** · Component Related

**Listener parameters**

- `AssetPreset` · `number` The asset preset ID to filter.

**Callback parameters**

- `InstanceID` · `number` The instance ID of the created component (not an EEntityType entity).

## InstanceRemoved

Triggered when a device component instance is destroyed.

**Event ID** · `80001`

**Event API** · `L1EventAPI`

**Group** · Component Related

**Listener parameters**

- `AssetPreset` · `number` The asset preset ID to filter.

**Callback parameters**

- `InstanceID` · `number` The instance ID of the destroyed component (not an EEntityType entity).

## FakePlayerGetItem

Triggered when an armed AI acquires an item.

**Event ID** · `90000`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that acquired the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## FakePlayerKillOther

Triggered when an armed AI kills or downs another character.

**Event ID** · `90001`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `TeamID` · `int|nil` The team ID of the armed AI to filter (nil means all teams).
- `ArmedAICharacter` · `WoWCharacterBase|nil` The specific armed AI to filter (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that performed the kill.
- `VictimObject` · `WoWObjectBase` The character that was killed or downed.

## FakePlayerAttrChanged

Triggered when an armed AI's attribute value changes.

**Event ID** · `90002`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `AttributeType` · `int` The attribute type to filter.

## FakePlayerSpawned

Triggered when an armed AI is spawned.

**Event ID** · `90003`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAIPreset` · `ArmedAIPreset|nil` The armed AI config ID to filter (nil means all).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).
- `ArmedAICharacter` · `WoWCharacterBase|nil` The specific armed AI to filter (nil means all).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that was spawned.
- `SpawnRequestID` · `number` The spawn request ID (not an EEntityType entity).

## FakePlayerSpawnedTargetTeam

Triggered when an armed AI belonging to a specified team is spawned.

**Event ID** · `90004`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `TeamID` · `int` The team ID to filter.

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that was spawned.
- `SpawnRequestID` · `number` The spawn request ID (not an EEntityType entity).

## FakePlayerSpawnedRevive

Triggered when an armed AI revives.

**Event ID** · `90005`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that revived.

## FakePlayerDie

Triggered when an armed AI is defeated (dies).

**Event ID** · `90006`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to listen (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that was defeated.
- `KillerObject` · `WoWObjectBase` The character that defeated the armed AI (may be nil).

## FakePlayerDieOfTeam

Triggered when an armed AI belonging to a specified team is defeated.

**Event ID** · `90007`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `TeamID` · `int` The team ID to filter.

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that was defeated.
- `KillerObject` · `WoWObjectBase` The character that defeated the armed AI (may be nil).

## FakePlayerEquipItem

Triggered when an armed AI equips a weapon or armor item.

**Event ID** · `90011`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The specific armed AI to listen (nil means all).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that equipped the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## FakePlayerUnequipItem

Triggered when an armed AI unequips a weapon or armor item.

**Event ID** · `90012`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The specific armed AI to listen (nil means all).
- `TeamID` · `int|nil` The team ID to filter (nil or "" means all teams).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that unequipped the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## FakePlayerBuffAdded

Triggered when any armed AI gains a buff.

**Event ID** · `90013`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to listen (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that gained the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## FakePlayerBuffRemoved

Triggered when any armed AI loses a buff.

**Event ID** · `90014`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to listen (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that lost the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

## FakePlayerBuffTargetAdded

Triggered when an armed AI gains a specific buff.

**Event ID** · `90015`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to filter (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that gained the specific buff.

## FakePlayerBuffTargetRemoved

Triggered when an armed AI loses a specific buff.

**Event ID** · `90016`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to filter (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that lost the specific buff.

## FakePlayerBeHurt

Triggered when an armed AI receives damage.

**Event ID** · `90017`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to listen (nil means all armed AIs).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that received damage.
- `DamageCauserObject` · `WoWObjectBase` The character that caused the damage.
- `DamageValue` · `number` The damage amount dealt.

## FakePlayerCauseDamage

Triggered when an armed AI causes damage to another character.

**Event ID** · `90018`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase|nil` The armed AI to listen (nil means all armed AIs).
- `VictimObject` · `WoWObjectBase|nil` The victim to filter (nil means all characters).

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that caused the damage.
- `VictimObject` · `WoWObjectBase` The character that received the damage.
- `DamageValue` · `number` The damage amount dealt.

## FakePlayerPickupItem

Triggered when an armed AI picks up a pickup item.

**Event ID** · `90019`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that picked up the item.
- `ItemID` · `ItemPreset` The item configuration ID.

## TargetFakePlayerPickItem

Triggered when a specified armed AI picks up a pickup item.

**Event ID** · `90020`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The specific armed AI to listen.

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI that picked up the item.
- `PickupObject` · `WoWActorBase` The pickup item that was picked up.

## FakePlayerLevelChanged

Triggered when an armed AI's level changes (also triggered on initialization).

**Event ID** · `90021`

**Event API** · `L1EventAPI`

**Group** · Armed AI Related

**Listener parameters**

- `CodePlanID` · `string` The code plan ID to filter.

**Callback parameters**

- `ArmedAICharacter` · `WoWCharacterBase` The armed AI whose level changed.
- `Level` · `int` The new level value.
- `CodePlanID` · `string` The code plan ID.

## CustomEvent

Triggered when a custom event is fired by name or preset ID.

**Event ID** · `100000`

**Event API** · `L1EventAPI`

**Group** · Custom Event

**Listener parameters**

- `EventName` · `string|number` The custom event name or preset ID to listen.

**Callback parameters**

- `EventArgs` · `any` Variable arguments passed when the custom event was fired.

## BankProductPickUp

Triggered when a player picks up a contested object (bank product).

**Event ID** · `110000`

**Event API** · `L1EventAPI`

**Group** · Contested Object Related

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who picked up the contested object.
- `BankProductObject` · `WoWObjectBase` The contested object that was picked up.

## BankProductRelease

Triggered when a player releases (drops) a contested object.

**Event ID** · `110001`

**Event API** · `L1EventAPI`

**Group** · Contested Object Related

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who released the contested object.
- `BankProductObject` · `WoWObjectBase` The contested object that was released.

## BankProductCreate

Triggered when a contested object is created in the world.

**Event ID** · `110002`

**Event API** · `L1EventAPI`

**Group** · Contested Object Related

**Callback parameters**

- `BankProductObject` · `WoWObjectBase` The contested object that was created.

## BankProductDestroy

Triggered when a contested object is destroyed.

**Event ID** · `110003`

**Event API** · `L1EventAPI`

**Group** · Contested Object Related

**Callback parameters**

- `BankProductObject` · `WoWObjectBase` The contested object that was destroyed.

## CustomUIClicked

Triggered when a player clicks a custom UI button.

**Event ID** · `120000`

**Event API** · `L1EventAPI`

**Group** · Custom UI

**Listener parameters**

- `InstanceID` · `number` The instance ID of the custom UI device (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` Server only: the player to filter (nil means all players). Ignored on clients.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who clicked the button.

## CustomUILongPressed

Triggered when a player long-presses a custom UI button.

**Event ID** · `120001`

**Event API** · `L1EventAPI`

**Group** · Custom UI

**Listener parameters**

- `InstanceID` · `number` The instance ID of the custom UI device (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` Server only: the player to filter (nil means all players). Ignored on clients.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who long-pressed the button.

## CustomUILongPressReleased

Triggered when a player releases a long-press on a custom UI button.

**Event ID** · `120002`

**Event API** · `L1EventAPI`

**Group** · Custom UI

**Listener parameters**

- `InstanceID` · `number` The instance ID of the custom UI device (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` Server only: the player to filter (nil means all players). Ignored on clients.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who released the long-press.

## CustomUIInputCommitted

Triggered when a player finishes editing and commits text in a custom UI input box.

**Event ID** · `120003`

**Event API** · `L1EventAPI`

**Group** · Custom UI

**Listener parameters**

- `InstanceID` · `number` The instance ID of the custom UI device (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` Server only: the player to filter (nil means all players). Ignored on clients.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who committed the input text.
- `InputText` · `string` The text committed by the player.

## PawnKillOther

Triggered when any character (player, monster, or armed AI) kills another character.

**Event ID** · `130000`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `KillerObject` · `WoWObjectBase` The character that performed the kill.
- `VictimObject` · `WoWObjectBase` The character that was killed.

**Notes**

- Aggregates: PlayerKill, MonsterKnockDown, FakePlayerKillOther

## PawnBeKilled

Triggered when any character (player, monster, or armed AI) is killed by another character.

**Event ID** · `130001`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `VictimObject` · `WoWObjectBase` The character that was killed.
- `KillerObject` · `WoWObjectBase` The character that performed the kill.

**Notes**

- Aggregates: PlayerBeKilled, MonsterKilled, FakePlayerDie

## PawnBeHurt

Triggered when any character (player, monster, or armed AI) receives damage.

**Event ID** · `130002`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `VictimObject` · `WoWObjectBase` The character that received damage.
- `DamageCauserObject` · `WoWObjectBase` The character that caused the damage.
- `DamageValue` · `number` The damage amount dealt.

**Notes**

- Aggregates: PlayerBeHurt, MonsterBeHurt, FakePlayerBeHurt

## PawnHurt

Triggered when any character (player, monster, or armed AI) causes damage to another character.

**Event ID** · `130003`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `DamageCauserObject` · `WoWObjectBase` The character that caused the damage.
- `VictimObject` · `WoWObjectBase` The character that received the damage.
- `DamageValue` · `number` The damage amount dealt.

**Notes**

- Aggregates: PlayerCausedHurt, MonsterCausedHurt, FakePlayerCauseDamage

## PawnRevive

Triggered when any character (player, monster, or armed AI) is created or revives.

**Event ID** · `130004`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that was created or revived.

**Notes**

- Aggregates: PlayerBorn, PlayerRevive, MonsterSpawned, FakePlayerSpawned, FakePlayerSpawnedRevive

## PawnAnyBuffAdd

Triggered when any character (player, monster, or armed AI) gains any buff.

**Event ID** · `130005`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that gained the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

**Notes**

- Aggregates: PlayerAddBuff, MonsterBuffAdded, FakePlayerBuffAdded

## PawnAnyBuffRemove

Triggered when any character (player, monster, or armed AI) loses any buff.

**Event ID** · `130006`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that lost the buff.
- `BuffID` · `BuffPreset` The buff configuration ID.

**Notes**

- Aggregates: PlayerRemoveBuff, MonsterBuffRemoved, FakePlayerBuffRemoved

## PawnSpecificBuffAdd

Triggered when any character (player, monster, or armed AI) gains a specific buff.

**Event ID** · `130007`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that gained the specific buff.

**Notes**

- Aggregates: PlayerAddBuff (filtered), MonsterBuffTargetAdded, FakePlayerBuffTargetAdded

## PawnSpecificBuffRemove

Triggered when any character (player, monster, or armed AI) loses a specific buff.

**Event ID** · `130008`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Listener parameters**

- `BuffID` · `BuffPreset` The specific buff ID to listen.
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that lost the specific buff.

**Notes**

- Aggregates: PlayerRemoveBuff (filtered), MonsterBuffTargetRemoved, FakePlayerBuffTargetRemoved

## PawnHealthChange

Triggered when any character's health value changes.

**Event ID** · `130009`

**Event API** · `L1EventAPI`

**Group** · Unified Pawn

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character whose health changed.
- `CurrentHealth` · `number` The current health value.
- `MaxHealth` · `number` The maximum health value.

## VehicleImpactCharacter

Triggered when a vehicle collides with a player or armed AI character.

**Event ID** · `140000`

**Event API** · `L1EventAPI`

**Group** · Collision

**Listener parameters**

- `VehicleCharacter` · `WoWActorBase|nil` The vehicle to listen (0 means all vehicles).
- `CharacterObject` · `WoWObjectBase|nil` The character to filter (nil means all characters).

**Callback parameters**

- `VehicleCharacter` · `WoWActorBase` The vehicle that collided.

## InstancePressed

Triggered when a player presses (interacts with) a device component instance. Use together with InstanceAPIObject APIs in GameLua.Mod.CreativeBase.Gameplay.CreativeLua.slua.ApiObject.InstanceAPIObject (for example, call SetInstanceDrag to enable press/release callbacks). Players can also enter the scene and apply empowerment to objects, then interact to trigger this event.

**Event ID** · `150000`

**Event API** · `L1EventAPI`

**Group** · Instance Interaction

**Listener parameters**

- `InstanceID` · `number` The instance ID of the device to listen (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` The player to filter (nil means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who pressed the device.
- `PressLocation` · `FVector` The world location where the press occurred.

## InstanceReleased

Triggered when a player releases (stops interacting with) a device component instance. Use together with InstanceAPIObject APIs in GameLua.Mod.CreativeBase.Gameplay.CreativeLua.slua.ApiObject.InstanceAPIObject (for example, call SetInstanceDrag to enable press/release callbacks). Players can also enter the scene and apply empowerment to objects, then interact to trigger this event.

**Event ID** · `150001`

**Event API** · `L1EventAPI`

**Group** · Instance Interaction

**Listener parameters**

- `InstanceID` · `number` The instance ID of the device to listen (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase|nil` The player to filter (nil means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who released the device.
- `ReleaseLocation` · `FVector` The world location where the release occurred.

## CharacterAnimationPlayed

Triggered when any character plays an animation.

**Event ID** · `160000`

**Event API** · `L1EventAPI`

**Group** · Character Animation

**Callback parameters**

- `CharacterObject` · `WoWObjectBase` The character that played the animation.
- `AnimationID` · `number` The animation identifier.

## SkillEmptyNodeStart

Triggered when a skill's empty node (instant or duration) starts executing.

**Event ID** · `170000`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.
- `SkillActionID` · `int` The skill node ID (i.e. _CurSubGraphName) to filter.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill empty node started.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillEmptyNodeEnd

Triggered when a skill's empty duration node ends.

**Event ID** · `170001`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.
- `SkillActionID` · `int` The skill node ID (i.e. _CurSubGraphName) to filter.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill empty node ended.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PredictProjectileFirstOverlap

Triggered when a predicted projectile skill node's projectile first collides with an object.

**Event ID** · `170002`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.
- `SkillActionID` · `int` The skill node ID (i.e. _CurSubGraphName) to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that collided.
- `PlayerState` · `WoWPlayerStateBase` The player who owns the projectile.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PredictProjectileStoped

Triggered when a predicted projectile skill node's projectile stops moving.

**Event ID** · `170003`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.
- `SkillActionID` · `int` The skill node ID (i.e. _CurSubGraphName) to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that stopped.
- `PlayerState` · `WoWPlayerStateBase` The player who owns the projectile.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PredictProjectileCreated

Triggered when a predicted projectile skill node creates a projectile.

**Event ID** · `170004`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.
- `SkillActionID` · `int` The skill node ID (i.e. _CurSubGraphName) to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that was created.
- `PlayerState` · `WoWPlayerStateBase` The player who owns the projectile.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PlayerGetSkill

Triggered when a player acquires any skill.

**Event ID** · `170005`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who acquired the skill.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PlayerLostSkill

Triggered when a player loses any skill.

**Event ID** · `170006`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who lost the skill.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillEnterCD

Triggered when a skill enters cooldown.

**Event ID** · `170007`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill entered cooldown.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillExitCD

Triggered when a skill exits cooldown (becomes ready to use again).

**Event ID** · `170008`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill exited cooldown.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillInterupted

Triggered when a skill is interrupted during execution.

**Event ID** · `170009`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill was interrupted.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillEnded

Triggered when a skill ends (either normally or interrupted).

**Event ID** · `170010`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill ended.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillFinished

Triggered when a skill ends normally (not interrupted).

**Event ID** · `170011`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill finished normally.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillBeforePreparaPhase

Triggered before a skill's preparation phase begins (preparation nodes not yet executed).

**Event ID** · `170014`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill is about to enter preparation phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillInPreparaPhase

Triggered when a skill enters the preparation phase (preparation nodes already executed).

**Event ID** · `170015`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill is in preparation phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillInteruptedInPreparaPhase

Triggered when a skill is interrupted during the preparation phase.

**Event ID** · `170016`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill was interrupted in preparation phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillBeforeCastPhase

Triggered before a skill's cast phase begins (cast nodes not yet executed).

**Event ID** · `170017`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill is about to enter cast phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillInCastPhase

Triggered when a skill enters the cast phase (cast nodes already executed).

**Event ID** · `170018`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill is in cast phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillInteruptedInCastPhase

Triggered when a skill is interrupted during the cast phase.

**Event ID** · `170019`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill was interrupted in cast phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PlayerGetSpecificSkill

Triggered when a player acquires a specific skill.

**Event ID** · `170020`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who acquired the specific skill.
- `SkillID` · `SkillPreset` The skill configuration ID.

## PlayerLostSpecificSkill

Triggered when a player loses a specific skill.

**Event ID** · `170021`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who lost the specific skill.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillBeforePreparaPhase

Triggered before a specific skill's preparation phase begins (preparation nodes not yet executed).

**Event ID** · `170022`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill is about to enter preparation phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillInPreparaPhase

Triggered when a specific skill enters the preparation phase (preparation nodes already executed).

**Event ID** · `170023`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill is in preparation phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillBeforeCastPhase

Triggered before a specific skill's cast phase begins (cast nodes not yet executed).

**Event ID** · `170024`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill is about to enter cast phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillInCastPhase

Triggered when a specific skill enters the cast phase (cast nodes already executed).

**Event ID** · `170025`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill is in cast phase.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillInterupted

Triggered when a specific skill is interrupted during execution.

**Event ID** · `170026`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill was interrupted.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillEnded

Triggered when a specific skill ends (either normally or interrupted).

**Event ID** · `170027`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill ended.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillEnterCD

Triggered when a specific skill enters cooldown.

**Event ID** · `170028`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill entered cooldown.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillExitCD

Triggered when a specific skill exits cooldown (becomes ready to use again).

**Event ID** · `170029`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill exited cooldown.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SpecificSkillFinished

Triggered when a specific skill ends normally (not interrupted).

**Event ID** · `170030`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `SkillID` · `SkillPreset` The specific skill ID to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose specific skill finished normally.
- `SkillID` · `SkillPreset` The skill configuration ID.

## SkillCodePostLoaded

Triggered when a skill's Lua code finishes loading and is ready to execute.

**Event ID** · `170031`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill code finished loading.
- `SkillID` · `SkillPreset` The skill configuration ID whose code finished loading.

## SkillCodePreUnload

Triggered before a skill's Lua code begins unloading.

**Event ID** · `170032`

**Event API** · `L1EventAPI`

**Group** · Skill Node

**Listener parameters**

- `ActorSkillUUID` · `int` The skill instance ID (i.e. _CurCodeUID) to listen.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose skill code is about to unload.
- `SkillID` · `SkillPreset` The skill configuration ID whose code is about to unload.

## ProjectileFirstOverlap

Triggered when a visualized projectile first collides with a non-player object.

**Event ID** · `180000`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that collided.
- `ImpactPoint` · `FVector` The world location of the collision impact point.

## ProjectileStoped

Triggered when a visualized projectile stops moving.

**Event ID** · `180001`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that stopped.

## ProjectileCreated

Triggered when a visualized projectile is created.

**Event ID** · `180002`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that was created.

## ProjectileExploded

Triggered when a visualized projectile explodes.

**Event ID** · `180003`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that exploded.

## ProjectileFirstOverlapPawn

Triggered when a visualized projectile first collides with a player character.

**Event ID** · `180004`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that collided.
- `TargetPawn` · `WoWObjectBase` The character that was hit by the projectile.
- `ImpactPoint` · `FVector` The world location of the collision impact point.

## ProjectileOverlap

Triggered each time a visualized projectile collides with a non-player object.

**Event ID** · `180005`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that collided.
- `ImpactPoint` · `FVector` The world location of the collision impact point.

## ProjectileOverlapPawn

Triggered each time a visualized projectile collides with a player character.

**Event ID** · `180006`

**Event API** · `L1EventAPI`

**Group** · Projectile

**Listener parameters**

- `ProjectileObject` · `WoWActorBase` The projectile to listen.
- `Preset` · `number` The projectile preset ID to filter.

**Callback parameters**

- `ProjectileObject` · `WoWActorBase` The projectile that collided.
- `TargetPawn` · `WoWObjectBase` The character that was hit by the projectile.
- `ImpactPoint` · `FVector` The world location of the collision impact point.

## LuaCodeLoaded

Triggered when visual scripting Lua code finishes loading (timing-related event).

**Event ID** · `190000`

**Event API** · `L1EventAPI`

**Group** · Projectile

## OnAcceptGlobalSignal

Triggered when a global broadcast signal is received.

**Event ID** · `200000`

**Event API** · `L1EventAPI`

**Group** · Signal

**Listener parameters**

- `SignalID` · `number` The signal instance ID to filter (not an EEntityType entity).

**Callback parameters**

- `SignalID` · `number` The signal instance ID (not an EEntityType entity).

## OnAcceptionSignalWithPlayer

Triggered when a global broadcast signal is received, with the sender's player information.

**Event ID** · `200001`

**Event API** · `L1EventAPI`

**Group** · Signal

**Listener parameters**

- `SignalID` · `number` The signal instance ID to filter (not an EEntityType entity).

**Callback parameters**

- `SignalID` · `number` The signal instance ID (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase` The player who sent the signal.

## GameTaskStatusChanged

Triggered when a game task's status changes (e.g., not started → in progress → completed).

**Event ID** · `210000`

**Event API** · `L1EventAPI`

**Group** · Task Related

**Listener parameters**

- `TaskID` · `number` The task ID to filter.

**Callback parameters**

- `TaskID` · `number` The task ID whose status changed.
- `TaskStatus` · `int` The new task status value.

## GameTaskStageEntered

Triggered when a game task enters a new stage.

**Event ID** · `210001`

**Event API** · `L1EventAPI`

**Group** · Task Related

**Listener parameters**

- `TaskID` · `number` The task ID to filter.

**Callback parameters**

- `TaskID` · `number` The task ID that entered a new stage.
- `StageIndex` · `int` The index of the new stage.

## TalentNodeStateChanged

Triggered when a talent node's state changes (e.g., unlocked, activated, deactivated).

**Event ID** · `220000`

**Event API** · `L1EventAPI`

**Group** · Talent Node

**Listener parameters**

- `TalentNodeID` · `number` The talent node ID to filter.

**Callback parameters**

- `TalentNodeID` · `number` The talent node ID whose state changed.
- `NodeState` · `int` The new talent node state value.

## PropPurchased

Triggered when a player purchases a preset prop from the map store.

**Event ID** · `230000`

**Event API** · `L1EventAPI`

**Group** · Map Store

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who purchased the prop.
- `PropID` · `number` The preset prop ID that was purchased.

## PropUsed

Triggered when a player uses a preset prop from the map store.

**Event ID** · `230001`

**Event API** · `L1EventAPI`

**Group** · Map Store

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil or 0 means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who used the prop.
- `PropID` · `number` The preset prop ID that was used.

## SpecificPropPurchased

Triggered when a player purchases a specific preset prop from the map store.

**Event ID** · `230002`

**Event API** · `L1EventAPI`

**Group** · Map Store

**Listener parameters**

- `PropID` · `number` The specific prop ID to listen.
- `PlayerState` · `WoWPlayerStateBase|nil` The player to filter (nil means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who purchased the specific prop.
- `PropID` · `number` The specific preset prop ID that was purchased.

## SpecificPropUsed

Triggered when a player uses a specific preset prop from the map store.

**Event ID** · `230003`

**Event API** · `L1EventAPI`

**Group** · Map Store

**Listener parameters**

- `PropID` · `number` The specific prop ID to listen.
- `PlayerState` · `WoWPlayerStateBase|nil` The player to filter (nil means all players).

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who used the specific prop.
- `PropID` · `number` The specific preset prop ID that was used.

## TreasureSpawned

Triggered when a treasure chest is spawned in the world.

**Event ID** · `300000`

**Event API** · `L1EventAPI`

**Group** · Treasure Chest

**Callback parameters**

- `InstanceID` · `number` The instance ID of the treasure chest device (not an EEntityType entity).

## TreasureOpened

Triggered when a player opens a treasure chest.

**Event ID** · `300001`

**Event API** · `L1EventAPI`

**Group** · Treasure Chest

**Listener parameters**

- `InstanceID` · `number` The instance ID of the treasure chest device to listen (not an EEntityType entity).

**Callback parameters**

- `InstanceID` · `number` The instance ID of the treasure chest device (not an EEntityType entity).
- `PlayerState` · `WoWPlayerStateBase` The player who opened the treasure chest.

## TreasureDestroyed

Triggered when a treasure chest is destroyed.

**Event ID** · `300002`

**Event API** · `L1EventAPI`

**Group** · Treasure Chest

**Callback parameters**

- `InstanceID` · `number` The instance ID of the destroyed treasure chest device (not an EEntityType entity).

## OnPlayerTeleportArrived

Triggered when players arrive at a new level after teleport, joinData is guaranteed available.

**Event ID** · `400000`

**Event API** · `L1EventAPI`

**Group** · Multi Level

**Callback parameters**

- `PlayerList` · `table` The players who arrived.
- `LevelKey` · `string` The level key of the destination level.
- `JoinData` · `table` The teleport data carried during the switch (teleportData/perPlayerData).

## OnPlayerTeleportFailed

Triggered when any player fails to teleport to the target level.

**Event ID** · `400001`

**Event API** · `L1EventAPI`

**Group** · Multi Level

**Callback parameters**

- `PlayerList` · `table` The players who failed to teleport.
- `ErrMsg` · `string` The error message describing the failure reason.

## OnPlayerBeginTeleport

Triggered when players begin teleporting to another level (before the actual switch happens).

**Event ID** · `400002`

**Event API** · `L1EventAPI`

**Group** · Multi Level

**Callback parameters**

- `PlayerList` · `table` The players who are about to teleport.

## DynamicHeroAfterEnter

Fired on DS after DynamicTransformFeature AfterEnterHero. Mesh apply may still be async.

**Event ID** · `240000`

**Event API** · `L1EventAPI`

**Group** · Dynamic Hero (path C)

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil means all).
- `DynamicHeroID` · `int|nil` Filter by form id.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player who entered.
- `DynamicHeroID` · `int` The transform-data form id.
- `StateKey` · `string` Occupancy slot.
- `Reason` · `string` Enter or Replace.
- `PrevDynamicHeroID` · `int` Previous id when Reason=Replace.

## DynamicHeroBeforeExit

Fired on DS in BeforeExitHero while DynamicHeroID is still valid.

**Event ID** · `240001`

**Event API** · `L1EventAPI`

**Group** · Dynamic Hero (path C)

## DynamicHeroAfterExit

Fired on DS after leaving HeroID.DynamicTransform; character DynamicHeroID is already 0.

**Event ID** · `240002`

**Event API** · `L1EventAPI`

**Group** · Dynamic Hero (path C)

## DynamicHeroMeshReady

Fired on the client after the transform mesh finishes ProcessHead. Carries no mesh pointer.

**Event ID** · `240003`

**Event API** · `L1EventAPI`

**Group** · Dynamic Hero (path C)

**Listener parameters**

- `PlayerState` · `WoWPlayerStateBase|nil` The player to listen (nil means all).
- `DynamicHeroID` · `int|nil` Filter by form id.

**Callback parameters**

- `PlayerState` · `WoWPlayerStateBase` The player whose mesh is ready.
- `DynamicHeroID` · `int` The transform-data form id.
