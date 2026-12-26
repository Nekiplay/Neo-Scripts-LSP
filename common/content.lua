--- @meta
local content = {}

--- @class RuntimeItemSettings
--- @field name? string Display name, defaults to the custom ID.
--- @field base? string Vanilla item ID, defaults to minecraft:paper.
--- @field maxStackSize? integer From 1 to the vanilla base stack limit.
--- @field model? string Item model ID. Omit when using texture.
--- @field texture? string PNG or JPEG supplied in the request.

--- Prepare the settings of an item in a common server package.
--- @param settings? RuntimeItemSettings
--- @return RuntimeItemSettings
function content.createSettings(settings) end
content.itemSettings = content.createSettings
content.contentSettings = content.createSettings

--- In a common server package this defines a vanilla-backed item available to /give.
--- Native registration in a local startup script uses the full startup settings.
--- @param id string Unused namespaced item ID
--- @param settings? RuntimeItemSettings
--- @return string? id
function content.registerItem(id, settings) end

return content
