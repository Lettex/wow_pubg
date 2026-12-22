# WoWStaticMeshComponentBase

Static Mesh Component wrapper - represents a static mesh instance in the world.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/WoWStaticMeshComponentBase)

**Runtime** · Server, Client

**Group** · Components

**Extends** · [`WoWMeshComponentBase`](WoWMeshComponentBase.md)

## GetLocalBounds

**Runtime** · Server, Client

**Mode** · METHOD

Get the local bounding box of the mesh.

## GetStaticMesh

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Get the static mesh used by this component.

## SetForcedLodModel

**Runtime** · Server, Client

**Mode** · METHOD

Set the forced LOD model for this static mesh component.

**Parameters**

- `NewForcedLodModel` · `int` The LOD level to force. 0 means no forced LOD.

## SetStaticMesh

**Runtime** · Server, Client

**Mode** · METHOD

**Has override**

Set the static mesh used by this component.

**Parameters**

- `NewMesh` · `ModelPreset` The new static mesh asset to use. Can be a resource reference from CreativeAsset or a custom model asset.
