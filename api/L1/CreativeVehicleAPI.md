# CreativeVehicleAPI

CreativeVehicleAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/CreativeVehicleAPI)

**Runtime** · Server

**Group** · Vehicle

## CreateVehicle

**Runtime** · Server

**Mode** · METHOD

Create a vehicle.

**Parameters**

- `SpawnLocation` · `FVector` The spawn position.
- `VehicleType` · `VehiclePreset` The vehicle type. (This parameter involves resource loading/unloading. Please explicity register preset in vscode plugin and passing AssetRef to resolve this resource.)
- `SpawnDirection` · `FVector` The spawn direction, default is FVector(0, 0, 0).

**Returns**

- `result` · `WoWActorBase` The created vehicle, or 0 if creation failed.

## DestroyVehicle

**Runtime** · Server

**Mode** · METHOD

Destroy a vehicle.

**Parameters**

- `VehicleCharacter` · `WoWActorBase` The vehicle to destroy.

**Returns**

- `result` · `boolean` Whether the vehicle was successfully destroyed.

## PlayerAttemptEnterVehicle

**Runtime** · Server

**Mode** · METHOD

Player attempts to enter a vehicle.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to enter the vehicle.
- `VehicleCharacter` · `WoWActorBase` The vehicle to enter.

**Returns**

- `result` · `boolean` Whether the player successfully entered the vehicle.

## PlayerAttemptExitVehicle

**Runtime** · Server

**Mode** · METHOD

Player attempts to exit the current vehicle.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to exit the vehicle.

**Returns**

- `result` · `boolean` Whether the player successfully exited the vehicle.

## SetAllVehicleCollisionEnabled

**Runtime** · Server

**Mode** · METHOD

Set whether all vehicles have collision enabled.

**Parameters**

- `Enable` · `boolean` Whether to enable collision for all vehicles.

## SetCollisionEnabled

**Runtime** · Server

**Mode** · METHOD

Set whether a vehicle has collision enabled.

**Parameters**

- `VehicleCharacter` · `WoWActorBase` The vehicle to set.
- `Enable` · `boolean` Whether to enable collision.

## TeleportVehicle

**Runtime** · Server

**Mode** · METHOD

Teleport a vehicle to a specified location.

**Parameters**

- `VehicleCharacter` · `WoWActorBase` The vehicle to teleport.
- `TeleportToLocation` · `FVector` The destination location for teleportation.
- `TeleportToDirection` · `FVector` The direction after teleportation, default is FVector(0, 0, 0).
- `bMaintainSpeed` · `boolean` Whether to maintain the vehicle's speed after teleportation, default is false.

**Returns**

- `result` · `boolean` Whether the teleportation was successful.
