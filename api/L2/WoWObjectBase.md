# WoWObjectBase

Base wrapper for safe UObject identity, ownership, type, validity, path and world introspection.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWObjectBase)

**Runtime** · Server, Client

**Group** · Classes

## GetClass

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectClass`

Get the object's runtime UE class as an opaque WoWClass reference. The result can be passed to APIs that accept WoWClass.

**Returns**

- `Class` · `WoWClass` Runtime class of this object.

## GetFullName

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectFullName`

Get the fully qualified object name, including its runtime class and complete ownership path.

**Returns**

- `FullName` · `string` Class-qualified full object name.

## GetName

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectName`

Get the object's short instance name without its class or ownership path. Example: Pawn:GetName().

**Returns**

- `Name` · `string` Non-qualified object instance name.

## GetOuter

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectOuter`

Get the UObject that owns or contains this object. Returns nil when no outer object is available.

**Returns**

- `Outer` · `WoWObject|nil` Owning outer object, or nil.

## GetPathName

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectPathName`

Get the object's complete ownership path without the leading runtime class name.

**Returns**

- `PathName` · `string` Fully qualified object path.

## GetWorld

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `GetObjectWorld`

Get the world that owns this object. Returns nil for objects that are not associated with a world.

**Returns**

- `World` · `WoWObject|nil` Owning world object, or nil.

## IsA

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Check whether this object is an instance of the specified class or a subclass. Import the target class first; for example: local PawnClass = import("WoWPawnBase"); Pawn:IsA(PawnClass).

**Parameters**

- `Class` · `WoWClass` Target class reference obtained from import("ClassName") or loadClass(...).

**Returns**

- `bIsA` · `boolean` True when the object's runtime class is Class or derives from it.

## IsValid

**Runtime** · Server, Client

**Mode** · METHOD

**Static export** · `IsObjectValid`

Check whether the wrapped UObject still exists and can safely be used. Call this before reusing a long-lived object reference.

**Returns**

- `bIsValid` · `boolean` True when the UObject reference is still valid.
