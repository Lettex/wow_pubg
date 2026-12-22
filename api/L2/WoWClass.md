# WoWClass

Opaque UE class reference - can only be passed as parameter to other safe APIs

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWClass)

**Runtime** · Server, Client

**Group** · Utility

## GetClassName

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get sandbox wrapper class name resolved from this UClass inheritance chain

## GetSuperClass

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get direct parent class; returns nil when this class has no parent in the exported inheritance chain

## IsChildOf

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether this class derives from the target parent class

## New

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Construct object by invoking the wrapped class directly
