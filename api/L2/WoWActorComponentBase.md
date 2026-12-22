# WoWActorComponentBase

Actor Component base wrapper for exported runtime interfaces.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWActorComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWObjectBase`](WoWObjectBase.md)

## Fields

### `ComponentTags` · `string[]`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Merged runtime ComponentTags and editor-configured UserInitComponentTags as a deduplicated plain Lua table. Writes still update ComponentTags only.

### `OnComponentActivated` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Called when the component has been activated, with parameter indicating if it was from a reset.

### `OnComponentDeactivated` · `delegate`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Called when the component has been deactivated.

### `bAutoActivate` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Whether the component is activated at creation or must be explicitly activated.

## Activate

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Activate.

**Parameters**

- `bReset` · `boolean` Parameter b Reset.

## AddTag

**Runtime** · Server, Client

**Mode** · METHOD

Add a tag to this component. If a same-name tag already exists, or the input is nil/empty string, this call is a silent no-op. Callable on both Server and Client; each side operates on its own local ComponentTags and NO value replication is performed between them.

**Parameters**

- `Tag` · `string` Tag name to add. nil or empty string will be ignored.

## AddTickPrerequisiteActor

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `PrerequisiteActor` · `WoWActor` The actor to depend on.

## AddTickPrerequisiteComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `PrerequisiteComponent` · `WoWActorComponentBase` The component to depend on.

## ClearTags

**Runtime** · Server, Client

**Mode** · METHOD

Clear all tags on this component. Callable on both Server and Client; each side operates on its own local ComponentTags and NO value replication is performed between them.

## ComponentHasAllTags

**Runtime** · Server, Client

**Mode** · METHOD

Return true if this component owns ALL tags in the given list. An empty list returns true. Callable on both Server and Client; each side reads its own local ComponentTags and NO value replication is performed between them.

**Parameters**

- `TagList` · `string[]` Array of tag names to check.

**Returns**

- `Result` · `boolean` True if all tags exist on this component.

## ComponentHasAnyTags

**Runtime** · Server, Client

**Mode** · METHOD

Return true if this component owns ANY tag in the given list. An empty list returns false. Callable on both Server and Client; each side reads its own local ComponentTags and NO value replication is performed between them.

**Parameters**

- `TagList` · `string[]` Array of tag names to check.

**Returns**

- `Result` · `boolean` True if at least one tag exists on this component.

## ComponentHasTag

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Component Has Tag.

**Parameters**

- `Tag` · `string` Parameter Tag.

**Returns**

- `bHasTag` · `boolean` See if this component contains the supplied tag

## Deactivate

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Deactivate.

## GetComponentTags

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return a deduplicated snapshot combining runtime ComponentTags and editor-configured UserInitComponentTags as a plain Lua array table. Returns an empty table if no tags. Callable on both Server and Client; each side reads its own local ComponentTags and NO value replication is performed between them.

**Returns**

- `Result` · `string[]` Array of tag names (may be empty).

## GetComponentTickInterval

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

## GetOwner

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Get Owner.

## IsActive

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Active.

## IsBeingDestroyed

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Is Being Destroyed.

## IsComponentTickEnabled

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

## K2_DestroyComponent

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method K2 Destroy Component.

## ReceiveBeginPlay

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Receive Begin Play.

## ReceiveEndPlay

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Receive End Play.

**Parameters**

- `EndPlayReason` · `string` Parameter End Play Reason.

## RemoveTag

**Runtime** · Server, Client

**Mode** · METHOD

Remove all same-name tags from this component. If no matching tag exists, or the input is nil/empty string, this call is a silent no-op. Callable on both Server and Client; each side operates on its own local ComponentTags and NO value replication is performed between them.

**Parameters**

- `Tag` · `string` Tag name to remove. nil or empty string will be ignored.

## RemoveTickPrerequisiteActor

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `PrerequisiteActor` · `WoWActor` The actor to remove dependency on.

## RemoveTickPrerequisiteComponent

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `PrerequisiteComponent` · `WoWActorComponentBase` The component to remove dependency on.

## SetActive

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Set Active.

**Parameters**

- `bNewActive` · `boolean` Parameter b New Active.
- `bReset` · `boolean` Parameter b Reset.

## SetAutoActivate

**Runtime** · Server, Client

**Mode** · METHOD

Set whether the component should be auto activated.

**Parameters**

- `bNewAutoActivate` · `boolean` Whether to auto activate.

## SetComponentTickEnabled

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `bEnabled` · `boolean` Whether to enable component tick.

## SetComponentTickInterval

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `TickInterval` · `number` Parameter Tick Interval.

## SetTickGroup

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `NewTickGroup` · `integer` New tick group (ETickingGroup enum value).

## SetTickableWhenPaused

**Runtime** · Server, Client

**Mode** · METHOD

**Deprecated**

[Deprecated for PUBG Mobile UGC] Component Tick APIs are not recommended; use AddTimer and related timer APIs instead.

**Parameters**

- `bTickableWhenPaused` · `boolean` Whether to tick when paused.

## ToggleActive

**Runtime** · Server, Client

**Mode** · METHOD

Exposed method Toggle Active.
