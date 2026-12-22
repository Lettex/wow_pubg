# WoWActorComponent

Env-facing WoWActorComponent wrapper for player inheritance and core helper methods.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWActorComponent)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWCustomActorComponentBase`](WoWCustomActorComponentBase.md)

**Environment class** · `EnvLua.Core.WoWActorComponent`

## DestroyComponent

**Runtime** · Server, Client

**Mode** · METHOD

Destroy this component through the K2 destroy helper.

**Parameters**

- `Object` · `WoWObject|nil` Optional object parameter forwarded to K2_DestroyComponent.

## OnPostConstruct

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback after ActorComponent construction is complete.

## OnReceiveBeginPlay

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback for ActorComponent BeginPlay.

## OnReceiveEndPlay

**Runtime** · Server, Client

**Mode** · METHOD

**Implementable method**

Callback for ActorComponent EndPlay.

**Parameters**

- `EndPlayReason` · `EndPlayReason` End play reason.
