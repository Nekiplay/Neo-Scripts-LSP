--- @meta
local content = {}

--- @class RuntimeItemSettings
--- @field name? string Display name, defaults to the custom ID.
--- @field base? string Vanilla item ID, defaults to minecraft:paper.
--- @field maxStackSize? integer From 1 to the vanilla base stack limit.
--- @field model? string Item model ID. Omit when using texture.
--- @field texture? string PNG or JPEG supplied in the request.

--- @class RuntimeBoxCorners
--- @field from number[] Minimum {x,y,z}.
--- @field to number[] Maximum {x,y,z}.

--- @alias RuntimeBox number[]|RuntimeBoxCorners
--- @alias RuntimeShape RuntimeBox|RuntimeBox[]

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
--- @field facing? 'fixed'|'player'|'look'|'face' North by default. Rotate toward the player, along horizontal look, or outward from the clicked face.
--- @field stairs? boolean Use vanilla stair placement and corners. Omit facing and shape fields.
--- @field collision? boolean Default true.
--- @field noCollision? boolean Inverse of collision. Specify only one.
--- @field shape? RuntimeShape Shared outline and collision. One box {x1,y1,z1,x2,y2,z2} or {from=...,to=...}, or up to 16 boxes in 0..16.
--- @field hitbox? RuntimeShape Targeting outline. Used for both shapes when supplied alone.
--- @field collisionShape? RuntimeShape Physical collision. Used for both when supplied alone. Disabled by noCollision=true or collision=false.

--- @param settings RuntimeBlockSettings
--- @return RuntimeBlockSettings
function content.blockSettings(settings) end

--- In a common package also creates the block item. Keep the slot stable across restarts.
--- @param id string Unused namespaced block and item ID
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerBlock(id, settings) end

--- Common script stairs connect to custom and vanilla stairs. Use texture or a vanilla stair model.
--- Omit facing, hitbox, shape and collisionShape. Keep the slot and stair type stable.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerStairs(id, settings) end

content.registerStair = content.registerStairs

--- Common package slab with vanilla stone_slab behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerSlab(id, settings) end

--- Common package fence with vanilla oak_fence behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerFence(id, settings) end

--- Common package door with vanilla oak_door behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerDoor(id, settings) end

--- Common package trapdoor with vanilla oak_trapdoor behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerTrapdoor(id, settings) end
content.registerTrapDoor = content.registerTrapdoor

--- Common package container with vanilla barrel behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerContainer(id, settings) end
content.registerChest = content.registerContainer
content.registerContainerBlock = content.registerContainer
content.registerBlockWithContainer = content.registerContainer
content.registerBlockEntity = content.registerContainer

--- Common package workstation with vanilla crafting_table behavior. Keep the slot and kind permanent.
--- @param id string
--- @param settings RuntimeBlockSettings
--- @return string id
function content.registerWorkstation(id, settings) end
content.registerWorkbench = content.registerWorkstation
content.registerCraftingTable = content.registerWorkstation
content.registerWorkStation = content.registerWorkstation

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
