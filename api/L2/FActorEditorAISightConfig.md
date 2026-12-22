# FActorEditorAISightConfig

FActorEditorAISightConfig - sight sense config for AI perception. Only used when bEnableSight is true.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FActorEditorAISightConfig)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `LoseSightRadius` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Distance to keep an already-spotted target visible; typically greater than SightRadius.

### `PeripheralVisionAngleDegrees` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Half-angle of the sight cone in degrees (0-180). 90 means a full 180 forward FOV.

### `SightRadius` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Max distance at which a target can be initially spotted.
