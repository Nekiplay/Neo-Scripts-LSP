--- @meta

--- @alias MenuType 'chest'|'hopper'|'dispenser'|'dropper'|'shulker'|'anvil'

--- @class MenuOptions
--- @field type? MenuType Defaults to chest.
--- @field title? string Defaults to Menu.
--- @field rows? integer Chest rows, 1 through 6. Defaults to 3.
--- @field allowTake? boolean Allow withdrawals by default. Initially false.
--- @field mode? 'input'|'vanilla' Use input for a text prompt or vanilla for anvil crafting.
--- @field text? string Initial anvil text.

--- @class MenuEntry
--- @field id? string Namespaced item ID.
--- @field item? string|item Alternative to id.
--- @field count? integer
--- @field name? string
--- @field lore? string[]
--- @field glow? boolean
--- @field allowTake? boolean Override the menu's withdrawal rule.

---Compare the handle with event.container. Numeric IDs can be reused.
--- @class LuaContainer
--- @field id integer
--- @field containerId integer Same as id.
--- @field type MenuType
--- @field title string
--- @field size integer Top slots are numbered from 0 to size - 1.
--- @field player? entity Viewer while open.
--- @field mode? 'input'|'vanilla' Anvil mode.
--- @field name? string Current anvil text.
--- @field cost? integer Anvil level cost.
local LuaContainer = {}

---Replace a top slot. Pass nil to clear it.
--- @overload fun(slot: integer, entry: string|item|MenuEntry|nil, count?: integer): boolean
--- @param slot integer
--- @param entry string|item|MenuEntry|nil
--- @param count? integer Overrides the entry count.
--- @return boolean
function LuaContainer:setItem(slot, entry, count) end

---Read a top slot. Empty or closed slots return nil.
--- @overload fun(slot: integer): item?
--- @param slot integer
--- @return item?
function LuaContainer:getItem(slot) end

---Empty a top slot.
--- @overload fun(slot: integer): boolean
--- @param slot integer
--- @return boolean
function LuaContainer:removeItem(slot) end

---Check whether the viewer may take this stack.
--- @overload fun(slot: integer): boolean
--- @param slot integer
--- @return boolean
function LuaContainer:canTake(slot) end

---Change the withdrawal rule for a top slot.
--- @overload fun(slot: integer, allowed: boolean): boolean
--- @param slot integer
--- @param allowed boolean
--- @return boolean
function LuaContainer:setCanTake(slot, allowed) end

---Empty the top inventory.
--- @overload fun(): boolean
--- @return boolean
function LuaContainer:clear() end

---Check whether this window is still active.
--- @overload fun(): boolean
--- @return boolean
function LuaContainer:isOpen() end

---Close the window.
--- @overload fun(): boolean
--- @return boolean
function LuaContainer:close() end

return LuaContainer
