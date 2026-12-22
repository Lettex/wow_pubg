# EnvironmentAPI

EnvironmentAPI visual programming API wrapper.

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l1/EnvironmentAPI)

**Runtime** · Server, Client

**Group** · Scene / Environment

## GetRandomColor

**Runtime** · Server, Client

**Mode** · METHOD

Get random color.

**Returns**

- `result` · `Vector` Random color value, each component (R, G, B) in range 0-1.

## GetWeatherId

**Runtime** · Server, Client

**Mode** · METHOD

Get current weather.

**Returns**

- `result` · `WeatherPreset` The current weather ID.

## IsTheSameWeather

**Runtime** · Server, Client

**Mode** · METHOD

Check if the specified weather ID matches the current weather.

**Parameters**

- `WeatherId` · `WeatherPreset` Weather ID to compare.

**Returns**

- `result` · `boolean` True if the specified weather ID matches the current weather.

## SetCameraShake

**Runtime** · Server, Client

**Mode** · METHOD

Set camera shake.

**Parameters**

- `PlayerState` · `WoWPlayerStateBase` The player to apply the camera shake effect.
- `Scale` · `number` Shake magnitude, range 0-99.
- `Duration` · `number` Duration in seconds.

## SetDirLightColor

**Runtime** · Server, Client

**Mode** · METHOD

Set light source color.

**Parameters**

- `ColorVal` · `Vector` Color value, each component (R, G, B) in range 0-1.

## SetDirLightIntensity

**Runtime** · Server, Client

**Mode** · METHOD

Sets directional light intensity.

**Parameters**

- `Val` · `number` Intensity, range 1-10.

## SetDirLightPitch

**Runtime** · Server, Client

**Mode** · METHOD

Set light source elevation angle, angle between directional light and horizon.

**Parameters**

- `DegreeVal` · `number` Angle in degrees, range -90 to 90.

## SetDirLightYaw

**Runtime** · Server, Client

**Mode** · METHOD

Set light source azimuth angle, horizontal angle relative to north.

**Parameters**

- `DegreeVal` · `number` Angle in degrees, range -180 to 180.

## SetSkyLightIntensity

**Runtime** · Server, Client

**Mode** · METHOD

Set sky light intensity.

**Parameters**

- `Val` · `number` Intensity, range 0-10.

## SetWeatherId

**Runtime** · Server, Client

**Mode** · METHOD

Set weather.

**Parameters**

- `WeatherId` · `WeatherPreset` Weather ID.

## StopCameraShake

**Runtime** · Server, Client

**Mode** · METHOD

Stop the camera shake previously triggered by SetCameraShake.

**Parameters**

- `PlayerUUID` · `WoWPlayerStateBase` The player whose camera shake will be stopped.
