---@meta

---Optional server module. Use require("luckperms") on the server thread.
---Unavailable lookups return false, nil or an empty list according to the return type.
---@class luckperms
local luckperms = {}

---Checks whether the LuckPerms provider is ready.
---@return boolean
function luckperms.isAvailable() end

---Checks effective permissions in the online player's current context.
---@param player entity|string Online player entity, name or UUID string.
---@param permission string Permission node.
---@return boolean
function luckperms.hasPermission(player, permission) end

---Checks effective group permissions in the server context.
---@param group string Group name.
---@param permission string Permission node.
---@return boolean
function luckperms.groupHasPermission(group, permission) end

---Returns the primary group name or nil if unavailable.
---@param player entity|string Online player entity, name or UUID string.
---@return string?
function luckperms.getPrimaryGroup(player) end

---Lists active group names including inherited groups.
---@param player entity|string Online player entity, name or UUID string.
---@return string[]
function luckperms.getGroups(player) end

---Lists online players with direct or inherited membership.
---@param group string Group name.
---@return entity[]
function luckperms.getPlayersInGroup(group) end

---Creates and saves a group. Returns false if it already exists or LuckPerms is unavailable.
---@param group string Group name.
---@return boolean
function luckperms.createGroup(group) end

---Adds an online player to an existing group and saves the user.
---@param player entity|string Online player entity, name or UUID string.
---@param group string Group name.
---@return boolean
function luckperms.addToGroup(player, group) end

---Adds a permission node to an online player and saves the user.
---@param player entity|string Online player entity, name or UUID string.
---@param permission string Permission node.
---@param value? boolean Whether to grant or unset the permission. Defaults to true.
---@return boolean
function luckperms.addPermission(player, permission, value) end

---Adds a permission node to a group and saves the group.
---@param group string Group name.
---@param permission string Permission node.
---@param value? boolean Whether to grant or unset the permission. Defaults to true.
---@return boolean
function luckperms.addGroupPermission(group, permission, value) end

---Returns the effective prefix for an online player, or nil if unset/unavailable.
---@param player entity|string Online player entity, name or UUID string.
---@return string?
function luckperms.getPrefix(player) end

---Returns the effective suffix for an online player, or nil if unset/unavailable.
---@param player entity|string Online player entity, name or UUID string.
---@return string?
function luckperms.getSuffix(player) end

return luckperms
