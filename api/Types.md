# Types

## Primitive types

### any

Any type.

**Notes**

Concrete type depends on runtime context.

```lua
-- can be any value
```

### boolean

Lua boolean type.

**Notes**

Only nil and false are falsy; everything else is truthy.

```lua
local flag = true
```

### float

Floating-point type.

**Notes**

Represented as number in Lua.

```lua
local ratio = 0.5
```

### function

Lua function type.

**Notes**

First-class value and can be passed as callback.

```lua
local fn = function() end
```

### int

Integer type.

**Notes**

Represented as number in Lua.

```lua
local id = 10001
```

### nil

Lua nil type.

**Notes**

Represents "no value" or "not exists".

```lua
local obj = nil
```

### number

Lua numeric type.

**Notes**

Lua numeric values are represented as number.

```lua
local damage = 100
```

### string

Lua string type.

**Notes**

Maps to UE FString / FName / FText.

```lua
local name = "Hello"
```

### table

Lua table type.

**Notes**

Can be used as array, hash map, or mixed structure.

```lua
local t = {1, 2}
```

### void

No return value.

```lua
-- function returns nothing
```

## Preset types

### ActorPreset

Actor preset authored in the Actor editor. Represents a reusable Actor template that can be spawned or referenced at runtime.

### ArmedAIAnimationPreset

AI Character Animation Preset

Animation preset used by Armed AI characters to drive their full-body motion.

### ArmedAIPreset

Armed AI Preset

Armed AI preset defining an armed AI combatant's loadout, stats and behavior.

### BankProductPreset

Contestable Object Preset

Bank product preset used by contested-resource (bank) gameplay as a reward or deposit target.

### BuffPreset

Buff Preset

Buff preset describing a gameplay buff or debuff effect that can be applied to a target.

### CharacterAnimationPreset

Animation Preset

Full-body character animation preset used to override player character motion.

### ComponentPreset

Component preset authored in the Actor editor. Represents a reusable Actor component that can be attached to actors.

### CreativeAsset

Scenery Object Preset

Creative asset reference (asset ID) used to point to a piece of creative mode content such as a building block or decoration.

### CreativeGroupAsset

Prefab

Prefab

### CreativeProjectilePreset

Projectile Preset

Projectile preset used by skills or weapons that launch a projectile in the world.

### CustomUIInstance

UI control instance authored in the UI editor, such as a button, text or image widget placed on a custom UI canvas.

### EffectPreset

Special Effect Preset

Visual effect (VFX / particle) preset that can be played at a location or attached to an actor.

### ImagePreset

Image Preset

Image (texture / sprite) preset used by custom UI widgets, HUD elements or markers.

### ItemPreset

Item Preset

Item preset defining an inventory item's attributes, icon and usage behavior.

### ModelPreset

Model Preset

### MonsterAnimPreset

PvE Enemy Emote Preset

Animation preset used by monster characters to drive their motion.

### MonsterPreset

PvE Enemy Preset

Monster preset defining a monster's appearance, stats, skills and AI behavior.

### NPCAnimPreset

NPC Animation Preset

Animation preset used by NPC characters to drive their motion.

### NPCPreset

NPC Preset

NPC preset defining a non-player character's appearance, dialogue and behavior.

### PickupPreset

Pickup Preset

Pickup preset defining a world pickup object and the effect it grants when picked up.

### SkillPreset

Skill Preset

Skill preset defining a gameplay skill or ability, including its parameters and effects.

### SoundPreset

SFX Preset

Sound effect preset that can be played in the world or at a location.

### TreasurePreset

Crate Preset

Treasure chest preset defining the chest's appearance, drop contents and open behavior.

### UMGResPreset

UI Object

UI resource stored in the resource center; a reusable UMG canvas that can be loaded at runtime via WoWUIMgr.

### VehiclePreset

Vehicle Preset

Vehicle preset defining a drivable vehicle's appearance, stats and driving behavior.

### WeatherPreset

Weather Preset

Weather preset controlling ambient weather and environmental conditions such as rain, fog or wind.

## Global aliases for unlisted wrappers

- `FGuid` · `FGuidSluaClass`
- `FPrimaryAssetId` · `FPrimaryAssetIdSluaClass`
