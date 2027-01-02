--- @meta

--- @class input
local input = {}

---Vanilla attack cooldown for the equipped weapon, 0 to 1 (fully charged).
---@return number
function input.getAttackProgress() end


---Active keyboard layout on the Windows or Linux client thread. Unavailable values are nil.
---Linux may infer ru/en from key labels when XKB metadata is unavailable.
---Wayland checks Fcitx5 and IBus asynchronously. Recognized Chinese engines return "zh" and the engine ID.
--- @return string? language Language code such as "en" or "ru".
--- @return string? layoutId Windows KLID, Linux XKB layout with optional variant, or Chinese engine ID.
function input.getKeyboardLayout() end

--- @return boolean
function input.useItem() end

--- @param slot number
--- @return boolean
function input.silentUse(slot) end

--- @return boolean
function input.syncSelectedSlot() end

--- Attack block under crosshair
--- @return boolean
function input.attackBlock() end

--- Attack entity under crosshair
--- @return boolean
function input.attackEntity() end

--- Interact block under crosshair
--- @return boolean
--- @overload fun(raycast: raycastResult)
function input.interactBlock() end

--- Interact entity under crosshair
--- @return boolean
function input.interactEntity() end

--- @return boolean
function input.leftClick() end

--- @return boolean
function input.rightClick() end

--- @param slot number (from 0 to 8)
--- @return boolean
function input.setSelectedSlot(slot) end

--- @param pressed boolean
function input.setPressedSprinting(pressed) end

--- @param pressed boolean
function input.setPressedJump(pressed) end

--- @param pressed boolean
function input.setPressedSneak(pressed) end

--- @param pressed boolean
function input.setPressedForward(pressed) end

--- @param pressed boolean
function input.setPressedBack(pressed) end

--- @param pressed boolean
function input.setPressedLeft(pressed) end

--- @param pressed boolean
function input.setPressedRight(pressed) end

--- @param pressed boolean
function input.setPressedAttack(pressed) end

--- @param pressed boolean
function input.setPressedUse(pressed) end

--- @return number (from 0 to 8)
function input.getSelectedSlot() end

--- @return boolean
function input.isPressedSprinting() end

--- @return boolean
function input.isPressedJump() end

--- @return boolean
function input.isPressedSneak() end

--- @return boolean
function input.isPressedForward() end

--- @return boolean
function input.isPressedBack() end

--- @return boolean
function input.isPressedLeft() end

--- @return boolean
function input.isPressedRight() end

--- @return boolean
function input.isPressedAttack() end

--- @return boolean
function input.isPressedUse() end

--- @class breakingResult
--- @field progress number 0-1
--- @field blockpos blockpos

--- @return breakingResult
function input.getBreakingProgress() end

--- @param progress number 0-1
--- @return boolean
function input.setBreakingProgress(progress) end

--- Releases the captured mouse and shows the cursor.
--- @return boolean
function input.grabMouse() end

--- Captures the mouse and hides the cursor.
--- @return boolean
function input.ungrabMouse() end
