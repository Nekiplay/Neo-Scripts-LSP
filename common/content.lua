--- @meta
local content = {}

--- @class RuntimeItemSettings
--- @field name? string Display name, defaults to the custom ID.
--- @field base? string Vanilla item ID, defaults to minecraft:paper.
--- @field maxStackSize? integer From 1 to the vanilla base stack limit.
--- @field model? string Item model ID. Omit when using texture.
--- @field texture? string PNG or JPEG supplied in the request.

--- @class RuntimeBlockSettings
--- @field slot integer Permanent unique world slot, 0..255.
--- @field name? string Display name, defaults to the custom ID.
--- @field model? string Vanilla block model such as minecraft:block/stone (default).
--- @field texture? string Bundled square PNG or JPEG for all cube faces. Omit model.
--- @field maxStackSize? integer 1..64
--- @field hardness? number Default 1.5, -1 disables normal mining.
--- @field instabreak? boolean Overrides hardness with zero.
--- @field resistance? number Blast resistance, default 1.5.
--- @field friction? number 0..1, default 0.6.
--- @field speedFactor? number 0..4, default 1.
--- @field jumpFactor? number 0..4, default 1.
--- @field sound? string SoundType field, e.g. stone, glass, wood.
--- @field collision? boolean Default true.
--- @field noCollision? boolean Inverse of collision. Specify only one.
--- @field shape? number[] Outline and collision box {x1,y1,z1,x2,y2,z2} in 0..16.

--- @param settings RuntimeBlockSettings
--- @return RuntimeBlockSettings
function content.blockSettings(settings) end

--- In a common package also creates the block item. Keep the slot stable across restarts.
--- @param id string Unused namespaced block and item ID
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerBlock(id, settings) end

--- Prepare settings in a common server package.
--- @overload fun(settings: RuntimeBlockSettings): RuntimeBlockSettings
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
