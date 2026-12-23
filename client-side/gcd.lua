--- @meta

---Preview rotations without moving the camera or changing aim.
--- @class gcd
local gcd = {}

---Read the current mouse sensitivity.
--- @return number
function gcd.getSensitivity() end

---Read the mouse rotation step in degrees.
--- @return number
function gcd.getGCD() end

---Preview a server rotation rounded to the mouse sensitivity step.
--- @param yaw number
--- @param pitch number
--- @return rotation? preview Nil for invalid input or a missing player.
function gcd.getRotation(yaw, pitch) end

---Wrap camera yaw and clamp pitch to [-90, 90].
--- @param yaw number
--- @param pitch number
--- @return rotation? preview Nil for invalid input or a missing player.
function gcd.getCameraRotation(yaw, pitch) end

return gcd
