# WoWCapsuleComponentBase

Capsule Component wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWCapsuleComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWShapeComponentBase`](WoWShapeComponentBase.md)

## Fields

### `CapsuleHalfHeight` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Unscaled half-height including the hemisphere cap; cannot be less than CapsuleRadius.

### `CapsuleRadius` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Unscaled radius of the hemispheres and cylinder; cannot exceed CapsuleHalfHeight.

## GetScaledCapsuleHalfHeight

**Runtime** · Server, Client

**Mode** · METHOD

Capsule half-height including the hemisphere cap, scaled by the component shape scale.

**Returns**

- `ReturnValue` · `number` Capsule half-height including the hemisphere cap, scaled by the component shape scale.

## GetScaledCapsuleHalfHeight_WithoutHemisphere

**Runtime** · Server, Client

**Mode** · METHOD

Capsule half-height minus radius, excluding the hemisphere cap, scaled by the component shape scale.

**Returns**

- `ReturnValue` · `number` Capsule half-height minus radius, excluding the hemisphere cap, scaled by the component shape scale.

## GetScaledCapsuleRadius

**Runtime** · Server, Client

**Mode** · METHOD

Capsule radius, scaled by the component shape scale.

**Returns**

- `ReturnValue` · `number` Capsule radius, scaled by the component shape scale.

## GetScaledCapsuleSize

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return capsule radius and half-height including the hemisphere cap, scaled by the component shape scale.

**Returns**

- `OutRadius` · `number` Capsule radius, scaled by the component shape scale.
- `OutHalfHeight` · `number` Half-height including the hemisphere cap, scaled by the component shape scale.

## GetScaledCapsuleSize_WithoutHemisphere

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return capsule radius and half-height excluding the hemisphere cap, scaled by the component shape scale.

**Returns**

- `OutRadius` · `number` Capsule radius, scaled by the component shape scale.
- `OutHalfHeightWithoutHemisphere` · `number` Half-height excluding the hemisphere cap, scaled by the component shape scale.

## GetShapeScale

**Runtime** · Server, Client

**Mode** · METHOD

Return the uniform shape scale: the minimum axis scale of the component transform.

**Returns**

- `ReturnValue` · `number` Minimum component axis scale.

## GetUnscaledCapsuleHalfHeight

**Runtime** · Server, Client

**Mode** · METHOD

Capsule half-height including the hemisphere cap, ignoring component scaling.

**Returns**

- `ReturnValue` · `number` Capsule half-height including the hemisphere cap, ignoring component scaling.

## GetUnscaledCapsuleHalfHeight_WithoutHemisphere

**Runtime** · Server, Client

**Mode** · METHOD

Capsule half-height minus radius, excluding the hemisphere cap, ignoring component scaling.

**Returns**

- `ReturnValue` · `number` Capsule half-height minus radius, excluding the hemisphere cap, ignoring component scaling.

## GetUnscaledCapsuleRadius

**Runtime** · Server, Client

**Mode** · METHOD

Capsule radius, ignoring component scaling.

**Returns**

- `ReturnValue` · `number` Capsule radius, ignoring component scaling.

## GetUnscaledCapsuleSize

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return capsule radius and half-height including the hemisphere cap, ignoring component scaling.

**Returns**

- `OutRadius` · `number` Capsule radius, ignoring component scaling.
- `OutHalfHeight` · `number` Half-height including the hemisphere cap, ignoring component scaling.

## GetUnscaledCapsuleSize_WithoutHemisphere

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Return capsule radius and half-height excluding the hemisphere cap, ignoring component scaling.

**Returns**

- `OutRadius` · `number` Capsule radius, ignoring component scaling.
- `OutHalfHeightWithoutHemisphere` · `number` Half-height excluding the hemisphere cap, ignoring component scaling.

## SetCapsuleHalfHeight

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the unscaled capsule half-height including the hemisphere cap.

**Parameters**

- `HalfHeight` · `number` Half-height including the hemisphere cap.
- `bUpdateOverlaps` · `boolean|nil` Update overlaps if registered and colliding; defaults to true.

## SetCapsuleRadius

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the unscaled capsule radius.

**Parameters**

- `Radius` · `number` Radius of the hemispheres and cylinder.
- `bUpdateOverlaps` · `boolean|nil` Update overlaps if registered and colliding; defaults to true.

## SetCapsuleSize

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the unscaled capsule radius and half-height.

**Parameters**

- `InRadius` · `number` Radius of the hemispheres and cylinder.
- `InHalfHeight` · `number` Half-height including the hemisphere cap.
- `bUpdateOverlaps` · `boolean|nil` Update overlaps if registered and colliding; defaults to true.
