-- Call Run() from a client script after the local player is ready.
-- CameraAPIExample.Run()
-- To observe an actor that owns a camera: CameraAPIExample.Observe(nil, cameraActor).
---@class CameraAPIExample
local CameraAPIExample = {}

---Set the local player's follow distance and field of view.
function CameraAPIExample.Run()
    assert(WoWClient, "Run this example on the client")

    -- CameraAPI distances use meters; field of view uses degrees.
    -- nil selects the local player. These namespace functions use dot calls.
    assert(CameraAPI.SetCameraDistance(nil, 5, 0.3), "Camera distance request failed")
    assert(CameraAPI.SetCameraFOV(nil, 90, 0.3), "Camera FOV request failed")

    -- Readback is diagnostic; a transition may still be in progress.
    print("Camera distance:", CameraAPI.GetCameraDistance())
    print("Camera FOV:", CameraAPI.GetCameraFOV())
end

---Switch to an actor that owns a camera, blending over 0.3 seconds.
---@param playerState WoWPlayerStateBase|nil Required on the server; nil selects the local player on the client.
---@param targetActor WoWActorBase Live actor that owns the camera to observe.
---@return boolean accepted Whether the request was accepted, not whether blending has finished.
function CameraAPIExample.Observe(playerState, targetActor)
    assert(targetActor, "A camera-owning actor is required")
    if not WoWClient then assert(playerState, "Server calls require a player state") end
    return CameraAPI.SetViewTarget(playerState, targetActor, 0.3)
end

return CameraAPIExample
