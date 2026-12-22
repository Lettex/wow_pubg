# FVectorSluaClass

Global FVector slua class wrapper for static methods/constants

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FVectorSluaClass)

**Runtime** · Server, Client

**Group** · DataTypes

**Allowed globals** · `FVector`

**Global wrapper aliases** · `FVector`

## Fields

### `ForwardVector` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `ForwardVector` of type any.

### `OneVector` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `OneVector` of type any.

### `RightVector` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `RightVector` of type any.

### `UpVector` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `UpVector` of type any.

### `ZeroVector` · `any`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Field `ZeroVector` of type any.

## BoxPushOut

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls BoxPushOut.

**Parameters**

- `Normal` · `FVector` Reference normal vector.
- `Size` · `FVector` Z-axis value.

## Coincident

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Coincident.

**Parameters**

- `Normal1` · `FVector` Reference normal vector.
- `Normal2` · `FVector` Reference normal vector.
- `ParallelCosineThreshold` · `number` Input numeric value for `Coincident`.

## Coplanar

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Coplanar.

**Parameters**

- `Base1` · `FVector` Input vector for `Coplanar`.
- `Normal1` · `FVector` Reference normal vector.
- `Base2` · `FVector` Input vector for `Coplanar`.
- `Normal2` · `FVector` Reference normal vector.
- `ParallelCosineThreshold` · `number` Input numeric value for `Coplanar`.

## CreateOrthonormalBasis

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls CreateOrthonormalBasis.

**Parameters**

- `XAxis` · `FVector` Axis selector.
- `YAxis` · `FVector` Axis selector.
- `ZAxis` · `FVector` Axis selector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## CrossProduct

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls CrossProduct.

**Parameters**

- `A` · `FVector` Input vector for `CrossProduct`.
- `B` · `FVector` Input vector for `CrossProduct`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## DegreesToRadians

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DegreesToRadians.

**Parameters**

- `DegVector` · `FVector` Input vector for `DegreesToRadians`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Dist

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Dist.

**Parameters**

- `V1` · `FVector` Input vector for `Dist`.
- `V2` · `FVector` Input vector for `Dist`.

## Dist2D

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Dist2D.

**Parameters**

- `V1` · `FVector` Input vector for `Dist2D`.
- `V2` · `FVector` Input vector for `Dist2D`.

## DistSquared

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DistSquared.

**Parameters**

- `V1` · `FVector` Input vector for `DistSquared`.
- `V2` · `FVector` Input vector for `DistSquared`.

## DistSquared2D

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DistSquared2D.

**Parameters**

- `V1` · `FVector` Input vector for `DistSquared2D`.
- `V2` · `FVector` Input vector for `DistSquared2D`.

## DistSquaredXY

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DistSquaredXY.

**Parameters**

- `V1` · `FVector` Input vector for `DistSquaredXY`.
- `V2` · `FVector` Input vector for `DistSquaredXY`.

## DistXY

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DistXY.

**Parameters**

- `V1` · `FVector` Input vector for `DistXY`.
- `V2` · `FVector` Input vector for `DistXY`.

## Distance

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Distance.

**Parameters**

- `V1` · `FVector` Input vector for `Distance`.
- `V2` · `FVector` Input vector for `Distance`.

## DotProduct

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls DotProduct.

**Parameters**

- `A` · `FVector` Input vector for `DotProduct`.
- `B` · `FVector` Input vector for `DotProduct`.

## Orthogonal

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Orthogonal.

**Parameters**

- `Normal1` · `FVector` Reference normal vector.
- `Normal2` · `FVector` Reference normal vector.
- `OrthogonalCosineThreshold` · `number` Input numeric value for `Orthogonal`.

## Parallel

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Parallel.

**Parameters**

- `Normal1` · `FVector` Reference normal vector.
- `Normal2` · `FVector` Reference normal vector.
- `ParallelCosineThreshold` · `number` Input numeric value for `Parallel`.

## PointPlaneDist

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls PointPlaneDist.

**Parameters**

- `Point` · `FVector` Input vector for `PointPlaneDist`.
- `PlaneBase` · `FVector` Input vector for `PointPlaneDist`.
- `PlaneNormal` · `FVector` Reference normal vector.

## PointPlaneProject

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls PointPlaneProject.

**Parameters**

- `Point` · `FVector` Input vector for `PointPlaneProject`.
- `PlaneBase` · `FVector` Optional input accepted by `PointPlaneProject`.
- `PlaneNormal` · `FVector` Optional input accepted by `PointPlaneProject`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## PointsAreNear

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls PointsAreNear.

**Parameters**

- `Point1` · `FVector` Input vector for `PointsAreNear`.
- `Point2` · `FVector` Input vector for `PointsAreNear`.
- `Dist` · `number` Input numeric value for `PointsAreNear`.

## PointsAreSame

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls PointsAreSame.

**Parameters**

- `P` · `FVector` Input vector for `PointsAreSame`.
- `Q` · `FVector` Input vector for `PointsAreSame`.

## RadiansToDegrees

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls RadiansToDegrees.

**Parameters**

- `RadVector` · `FVector` Input vector for `RadiansToDegrees`.

**Returns**

- `ret1` · `FVector` Resulting vector.

## Triple

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls Triple.

**Parameters**

- `X` · `FVector` X-axis value.
- `Y` · `FVector` Y-axis value.
- `Z` · `FVector` Z-axis value.

## VectorPlaneProject

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

Calls VectorPlaneProject.

**Parameters**

- `V` · `FVector` Input vector for `VectorPlaneProject`.
- `PlaneNormal` · `FVector` Reference normal vector.

**Returns**

- `ret1` · `FVector` Resulting vector.

## __call

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

**Global callable names** · `FVector`

[Global callable name] FVector. Constructs a new value from the provided arguments.

**Parameters**

- `InF|V|InX` · `number|FVector2D` Optional input accepted by `__call`.
- `InZ|InY` · `number` Optional input accepted by `__call`.
- `InZ` · `number` Z-axis value.

**Returns**

- `ret1` · `FVector` Resulting vector.
