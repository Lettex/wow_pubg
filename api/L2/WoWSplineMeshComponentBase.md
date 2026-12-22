# WoWSplineMeshComponentBase

Spline Mesh Component wrapper - a static mesh deformed along a spline curve.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWSplineMeshComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWStaticMeshComponentBase`](WoWStaticMeshComponentBase.md)

## Fields

### `ForwardAxis` · `integer`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Forward axis of the spline mesh (ESplineMeshAxis).

### `SplineUpDir` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Up direction vector used by the spline mesh.

## GetEndPosition

**Runtime** · Server, Client

**Mode** · METHOD

Get the end position of the spline mesh.

**Returns**

- `result` · `FVector` End position.

## GetEndScale

**Runtime** · Server, Client

**Mode** · METHOD

Get the scale at the end of the spline mesh.

**Returns**

- `result` · `FVector2D` Scale at the end.

## GetEndTangent

**Runtime** · Server, Client

**Mode** · METHOD

Get the end tangent of the spline mesh.

**Returns**

- `result` · `FVector` End tangent direction.

## GetForwardAxis

**Runtime** · Server, Client

**Mode** · METHOD

Get the forward axis of the spline mesh.

**Returns**

- `result` · `integer` Forward axis enum (ESplineMeshAxis).

## GetSplineUpDir

**Runtime** · Server, Client

**Mode** · METHOD

Get the up direction used by the spline mesh.

**Returns**

- `result` · `FVector` Up direction vector.

## GetStartPosition

**Runtime** · Server, Client

**Mode** · METHOD

Get the start position of the spline mesh.

**Returns**

- `result` · `FVector` Start position.

## GetStartScale

**Runtime** · Server, Client

**Mode** · METHOD

Get the scale at the start of the spline mesh.

**Returns**

- `result` · `FVector2D` Scale at the start.

## GetStartTangent

**Runtime** · Server, Client

**Mode** · METHOD

Get the start tangent of the spline mesh.

**Returns**

- `result` · `FVector` Start tangent direction.

## SetEndPosition

**Runtime** · Server, Client

**Mode** · METHOD

Set the end position of the spline mesh.

**Parameters**

- `EndPos` · `FVector` End position.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetEndScale

**Runtime** · Server, Client

**Mode** · METHOD

Set the scale at the end of the spline mesh.

**Parameters**

- `EndScale` · `FVector2D` Scale at the end.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetEndTangent

**Runtime** · Server, Client

**Mode** · METHOD

Set the end tangent of the spline mesh.

**Parameters**

- `EndTangent` · `FVector` End tangent direction.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetForwardAxis

**Runtime** · Server, Client

**Mode** · METHOD

Set the forward axis of the spline mesh.

**Parameters**

- `InForwardAxis` · `integer` Forward axis enum (ESplineMeshAxis).
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetSplineUpDir

**Runtime** · Server, Client

**Mode** · METHOD

Set the up direction used by the spline mesh.

**Parameters**

- `InSplineUpDir` · `FVector` Up direction vector.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetStartAndEnd

**Runtime** · Server, Client

**Mode** · METHOD

Set both the start and end position/tangent of the spline mesh in one call.

**Parameters**

- `StartPos` · `FVector` Start position of the spline.
- `StartTangent` · `FVector` Start tangent direction.
- `EndPos` · `FVector` End position of the spline.
- `EndTangent` · `FVector` End tangent direction.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetStartPosition

**Runtime** · Server, Client

**Mode** · METHOD

Set the start position of the spline mesh.

**Parameters**

- `StartPos` · `FVector` Start position.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetStartScale

**Runtime** · Server, Client

**Mode** · METHOD

Set the scale at the start of the spline mesh.

**Parameters**

- `StartScale` · `FVector2D` Scale at the start.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## SetStartTangent

**Runtime** · Server, Client

**Mode** · METHOD

Set the start tangent of the spline mesh.

**Parameters**

- `StartTangent` · `FVector` Start tangent direction.
- `bUpdateMesh` · `boolean` Whether to update the mesh immediately.

## UpdateMesh

**Runtime** · Server, Client

**Mode** · METHOD

Force update the spline mesh geometry.
