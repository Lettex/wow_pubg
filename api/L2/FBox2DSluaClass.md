# FBox2DSluaClass

Global FBox2D slua class wrapper for constructor access

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FBox2DSluaClass)

**Runtime** · Server, Client

**Group** · DataTypes

**Allowed globals** · `FBox2D`

**Global wrapper aliases** · `FBox2D`

## __call

**Runtime** · Server, Client

**Mode** · METHOD

**Static**

**Global callable names** · `FBox2D`

[Global callable name] FBox2D. Constructs a new FBox2D. Overloads are mutually exclusive: use default `FBox2D()`, force-init `FBox2D(ForceInitFlag)`, or min/max `FBox2D(InMin, InMax)`.

**Parameters**

- `InitArg` · `integer|FVector2D` First argument for `__call`. When integer, uses `FBox2D(ForceInitFlag)` with 0 = ForceInit and 1 = ForceInitToZero, and do not pass InMax. When FVector2D, uses it as InMin and must pass InMax as the second argument.
- `InMax` · `FVector2D` Second argument, required only when InitArg is FVector2D (calls `FBox2D(InMin, InMax)`).

**Returns**

- `ret1` · `FBox2D` Resulting FBox2D.
