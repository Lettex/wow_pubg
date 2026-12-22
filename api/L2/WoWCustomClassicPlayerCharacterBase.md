# WoWCustomClassicPlayerCharacterBase

Env-facing WoWCustomClassicPlayerCharacter wrapper for creative-mode classic player character inheritance and helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCustomClassicPlayerCharacterBase)

**Runtime** · Server, Client

**Group** · Classes

**Extends** · [`WoWClassicPlayerCharacterBase`](WoWClassicPlayerCharacterBase.md), [`WoWCustomCharacterBase`](WoWCustomCharacterBase.md)

## AddMoveIgnoreActor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Make this character's movement ignore the given Actor: every physics-enabled component owned by this character skips all of that Actor's components during swept movement and movement overlaps. Does not globally disable collision or physics-simulation contact. Directional, so the other side may need a matching entry. Client changes are local.

**Parameters**

- `InActor` · `WoWActorBase` Actor whose components this character's movement should ignore.

## RemoveMoveIgnoreActor

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Stop this character's movement from ignoring the given Actor, restoring normal swept-movement blocking against its components. Does not change collision channels. Removes one entry only, so duplicate adds need repeated removals. Client changes are local.

**Parameters**

- `InActor` · `WoWActorBase` Actor whose movement-ignore entry will be removed.
