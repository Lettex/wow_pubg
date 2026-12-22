# WoWSplineComponentBase

Spline Component wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSplineComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWPrimitiveComponentBase`](WoWPrimitiveComponentBase.md)

## AddSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Add a new control point to the end of this spline. The curve is not automatically recalculated after adding — set bUpdateSpline to true to apply the change immediately.

**Parameters**

- `Position` · `FVector` Position of the new point.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## ClearSplinePoints

**Runtime** · Server, Client

**Mode** · METHOD

Remove all control points from this spline. After clearing, the spline length becomes 0 and has no segments. You must call AddSplinePoint or SetSplinePoints to add new points before the spline can be used again.

**Parameters**

- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## GetDirectionAtDistanceAlongSpline

**Runtime** · Server, Client

**Mode** · METHOD

Get direction at a given distance along the spline.

**Parameters**

- `Distance` · `number` Distance along the spline measured from the start (Index 0), in centimeters (cm). Values beyond the total spline length are allowed: for open splines they are clamped to the endpoint; for closed loops they wrap around.
- `CoordinateSpace` · `number` Coordinate space (0=Local, 1=World).

## GetLocationAtDistanceAlongSpline

**Runtime** · Server, Client

**Mode** · METHOD

Get location at a given distance along the spline.

**Parameters**

- `Distance` · `number` Distance along the spline measured from the start (Index 0), in centimeters (cm). Values beyond the total spline length are allowed: for open splines they are clamped to the endpoint; for closed loops they wrap around.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).

## GetLocationAtSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Get location at a given spline point index.

**Parameters**

- `Index` · `number` Control point index, 0-based. The valid range is 0 to GetNumberOfSplinePoints() - 1. Out-of-bounds values are silently ignored.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).

## GetLocationAtTime

**Runtime** · Server, Client

**Mode** · METHOD

Get location at a given time along the spline.

**Parameters**

- `Time` · `number` Time along the spline.
- `CoordinateSpace` · `number` Coordinate space (0=Local, 1=World).
- `bUseConstantVelocity` · `boolean` Use constant velocity.

## GetNumberOfSplinePoints

**Runtime** · Server, Client

**Mode** · METHOD

Get the number of points that make up this spline.

## GetSplineLength

**Runtime** · Server, Client

**Mode** · METHOD

Get the total length of this spline in centimeters. For closed loops, the length includes the closing segment from the last point back to the first.

## GetTangentAtDistanceAlongSpline

**Runtime** · Server, Client

**Mode** · METHOD

Get tangent at a given distance along the spline.

**Parameters**

- `Distance` · `number` Distance along the spline measured from the start (Index 0), in centimeters (cm). Values beyond the total spline length are allowed: for open splines they are clamped to the endpoint; for closed loops they wrap around.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).

## GetTangentAtSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Get the tangent at a given spline point.

**Parameters**

- `Index` · `number` Control point index, 0-based. The valid range is 0 to GetNumberOfSplinePoints() - 1. Out-of-bounds values are silently ignored.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).

## IsClosedLoop

**Runtime** · Server, Client

**Mode** · METHOD

Check whether this spline is a closed loop, where the first and last control points are connected to form a continuous circuit. Returns true if closed, false if open.

## RemoveSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Remove the control point at the specified Index (0-based) from this spline. If Index is out of bounds, the method fails silently and does nothing — validate with GetNumberOfSplinePoints beforehand.

**Parameters**

- `Index` · `number` Control point index, 0-based. The valid range is 0 to GetNumberOfSplinePoints() - 1. Out-of-bounds values are silently ignored.
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## SetClosedLoop

**Runtime** · Server, Client

**Mode** · METHOD

Set whether the spline is a closed loop.

**Parameters**

- `bInClosedLoop` · `boolean` Whether the spline should be a closed loop.
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## SetLocationAtSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Move an existing point to a new location.

**Parameters**

- `Index` · `number` Control point index, 0-based. The valid range is 0 to GetNumberOfSplinePoints() - 1. Out-of-bounds values are silently ignored.
- `Location` · `FVector` New location for the point.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## SetSplinePoints

**Runtime** · Server, Client

**Mode** · METHOD

Set the spline to an array of points.

**Parameters**

- `Points` · `TArray<FVector>` Array of points to set.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## SetTangentAtSplinePoint

**Runtime** · Server, Client

**Mode** · METHOD

Specify the tangent at a given spline point.

**Parameters**

- `Index` · `number` Control point index, 0-based. The valid range is 0 to GetNumberOfSplinePoints() - 1. Out-of-bounds values are silently ignored.
- `Tangent` · `FVector` Tangent vector to set.
- `bWorldSpace` · `number` Coordinate space selection: 0 = Local (relative to the spline's owning actor or parent component), 1 = World. If the spline is not yet attached to any actor, use 1 (World).
- `bUpdateSpline` · `boolean` Whether to recalculate the spline immediately after this operation. Default recommendation: pass true. If you are batching multiple point modifications for performance, pass false for all calls and invoke UpdateSpline() once at the end.

## UpdateSpline

**Runtime** · Server, Client

**Mode** · METHOD

Recalculate and commit the spline's internal cache. Most Set/Add/Remove methods already accept a bUpdateSpline parameter — pass true to apply changes immediately without calling this method separately. Only call UpdateSpline manually when you have made multiple point modifications with bUpdateSpline set to false, as a final step to apply all changes at once.
