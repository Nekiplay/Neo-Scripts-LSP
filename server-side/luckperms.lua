---@meta

---Optional server module. Use require("luckperms") on the server thread.
---Unavailable lookups return false, nil or an empty list according to the return type.
---@class luckperms
local luckperms = {}

---Checks whether the LuckPerms provider is ready.
--- @return boolean
function luckperms.isAvailable() end

---Checks effective permissions in the online player's current context.
--- @param player entity|string Online player entity, name or UUID string.
--- @param permission string Permission node.
--- @return boolean
function luckperms.hasPermission(player, permission) end

---Checks effective group permissions in the server context.
--- @param group string Group name.
--- @param permission string Permission node.
--- @return boolean
function luckperms.groupHasPermission(group, permission) end

---Returns the primary group name or nil if unavailable.
--- @param player entity|string Online player entity, name or UUID string.
--- @return string?
function luckperms.getPrimaryGroup(player) end

---Lists active group names including inherited groups.
--- @param player entity|string Online player entity, name or UUID string.
--- @return string[]
function luckperms.getGroups(player) end

---Lists online players with direct or inherited membership.
--- @param group string Group name.
--- @return entity[]
function luckperms.getPlayersInGroup(group) end

return luckperms
