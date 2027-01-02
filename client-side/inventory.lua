--- @meta

--- @class inventory
--- @field hoveredSlot integer? Zero-based menu index, including empty slots. Nil when no slot is hovered.
--- @field hoveredItem item? Stack in the slot under the pointer, or nil for an empty slot or no slot.
local inventory = {}

---Returns the same menu index as hoveredSlot, including for an empty slot.
--- @return integer?
function inventory.getHoveredSlot() end

---Returns the same stack as hoveredItem, independently of the stack held on the cursor.
--- @return item?
function inventory.getHoveredItem() end

---Whether the open menu slot accepts more items from the cursor.
---@param slot integer Zero-based menu index.
---@return boolean
function inventory.canDistribute(slot) end

---Send a quick craft gesture to the open menu. Excludes creative and local Lua menus.
---@param slots integer[] Unique destinations in visit order, using zero-based menu indices.
---@param button? integer 0 for even shares, 1 for one per slot.
---@return boolean sent
function inventory.distribute(slots, button) end

---Swap a menu slot with a hotbar slot while the cursor is empty.
---@param slot integer Zero-based menu slot.
---@param index integer Zero-based hotbar index (0–8).
---@return boolean sent
function inventory.swapHotbar(slot, index) end

--- @return boolean
function inventory.isSignOpened() end

--- @return boolean
function inventory.isAnyScreenOpened() end

--- @return boolean
function inventory.isContainerScreenOpened() end

--- @return boolean
function inventory.isChatOpened() end

--- @return number
function inventory.getContainerSlots() end

--- @return string?
function inventory.getChestTitle() end

--- @param slot number
--- @return item?
function inventory.getStackFromContainer(slot) end

--- @param slot number
--- @return item?
function inventory.getStack(slot) end

--- @param slot number
--- @param item item
--- @return boolean
function inventory.setStack(slot, item) end

--- @param slot number
--- @param item item
--- @return boolean
function inventory.setStackInContainer(slot, item) end

---Read a sign editor line.
--- @param line 0|1|2|3
--- @return string?
function inventory.getSignText(line) end

---Edit a sign line before submission.
--- @param line 0|1|2|3
--- @param text string
--- @return boolean?
function inventory.setSignText(line, text) end

--- @return boolean status
function inventory.doneSign() end

---Submit the four lines of the current sign. Alias of doneSign.
--- @return boolean
function inventory.confirmSign() end

--- @param slot number
--- @return boolean status
function inventory.leftClick(slot) end

--- @param slot number
--- @return boolean status
function inventory.rightClick(slot) end

--- @param slot number
--- @return boolean status
function inventory.shiftLeftClick(slot) end

--- @param slot number
--- @return boolean status
function inventory.shiftRightClick(slot) end

--- @param slot number
--- @return boolean status
function inventory.middleClick(slot) end

---Drop one item from a menu slot.
--- @param slot integer
--- @return boolean status
function inventory.drop(slot) end

---Drop the stack from a menu slot.
--- @param slot integer
--- @return boolean status
function inventory.dropAll(slot) end

--- @return boolean status
function inventory.closeScreen() end

--- @return boolean status
function inventory.openInventory() end
