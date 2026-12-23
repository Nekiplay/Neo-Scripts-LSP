---@meta

---@class world
local world = {}

--- Gets yaw and pitch to look exactly at the specified coordinates
--- @param x number | blockpos The X coordinate or a blockpos object.
--- @param y? number The Y coordinate (optional if blockpos is provided).
--- @param z? number The Z coordinate (optional if blockpos is provided).
--- @overload fun(pos: blockpos): rotation
--- @overload fun(pos: mutableblockpos): rotation
--- @return rotation
function world.getRotation(x, y, z) end

--- Returns the block type at the specified position.
--- @param x integer The X coordinate
--- @param y integer The Y coordinate
--- @param z integer The Z coordinate
--- @param id integer Block id
--- @return block?
--- @overload fun(pos: blockpos, id: number)
--- @overload fun(pos: blockpos, block: block)
--- @overload fun(pos: mutableblockpos, id: number)
--- @overload fun(pos: mutableblockpos, block: block)
--- @overload fun(x: number, y: number, z: number, block: block)
function world.setBlock(x, y, z, id) end

--- Returns the block type at the specified position.
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return block?
--- @overload fun(pos: blockpos): block?
function world.getBlock(x, y, z) end

--- Returns the block light.
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return integer?
--- @overload fun(pos: blockpos): integer?
--- @overload fun(pos: mutableblockpos): integer?
function world.getLight(x, y, z) end

--- Returns the block light.
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return integer?
--- @overload fun(pos: blockpos): integer?
--- @overload fun(pos: mutableblockpos): integer?
function world.getBrightness(x, y, z) end

--- Returns the block sky light.
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return integer?
--- @overload fun(pos: blockpos): integer?
--- @overload fun(pos: mutableblockpos): integer?
function world.getLightSky(x, y, z) end

--- Returns the block sky light.
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return integer?
--- @overload fun(pos: blockpos): integer?
--- @overload fun(pos: mutableblockpos): integer?
function world.getBrightnessSky(x, y, z) end

--- Returns the full state of the block at the specified position (including properties like rotation, waterlogged, etc.).
--- @param x number The X coordinate
--- @param y number The Y coordinate
--- @param z number The Z coordinate
--- @return block?
--- @overload fun(pos: blockpos): block?
--- @overload fun(pos: mutableblockpos): block?
function world.getBlockState(x, y, z) end

--- Checks whether the chunk has been loaded based on its coordinatesc.).
--- @param x number | blockpos The X coordinate
--- @param y? number The Y coordinate
--- @param z? number The Z coordinate
--- @return boolean
--- @overload fun(pos: blockpos): boolean
--- @overload fun(pos: mutableblockpos): boolean
function world.isBlockLoaded(x, y, z) end

--- Retrieves an entity by its ID
--- @param id number
--- @return entity?
function world.getEntityById(id) end

--- Returns a list of all entities within the rendering radius
--- @return entity[] entities List of entities (array of Entity objects)
function world.getEntities() end

--- Returns a list of all entities within the rendering radius
--- @return entity[] entities List of living entities (array of Entity objects)
function world.getLivingEntities() end

--- Returns a list of all entities within the rendering radius
--- @return entity[] entities List of armor stand entities (array of Entity objects)
function world.getArmorStandEntities() end

--- Returns a list of all entities within the specified box
--- @param box box
--- @return entity[] entities List of armor stand entities (array of Entity objects)
function world.getEntitiesInBox(box) end

--- Returns a list of all armor stand entities within the specified box
--- @param box box
--- @return entity[] entities List of armor stand entities (array of Entity objects)
function world.getArmorStandEntitiesInBox(box) end

--- Receives a block collision
--- @param x number | blockpos The X coordinate or a blockpos object.
--- @param y? number The Y coordinate (optional if blockpos is provided).
--- @param z? number The Z coordinate (optional if blockpos is provided).
--- @param block block
--- @return box[]
--- @overload fun(pos: blockpos, block: block): box[]
function world.getCollisionBoxes(x, y, z, block) end

--- Gets the block outline
--- @param x number | blockpos The X coordinate or a blockpos object.
--- @param y? number The Y coordinate (optional if blockpos is provided).
--- @param z? number The Z coordinate (optional if blockpos is provided).
--- @param block block
--- @return box[]
--- @overload fun(pos: blockpos, block: block): box[]
function world.getOutlineBoxes(x, y, z, block) end

--- Play sound in world
--- @param x number | blockpos The X coordinate or a blockpos object.
--- @param y? number The Y coordinate (optional if blockpos is provided).
--- @param z? number The Z coordinate (optional if blockpos is provided).
--- @param soudId string
--- @param volume number
--- @param pitch number
--- @return boolean
--- @overload fun(pos: blockpos, soudId: string, volume: number, pitch: volume): boolean
function world.playSound(x, y, z, soudId, volume, pitch) end

--- @class breakingBlockInfo
--- @field progress integer
--- @field blockpos blockpos
--- @field id integer
--- @field updatedRenderTick integer

--- @return breakingBlockInfo[]
function world.getBreakingBlocksInfo() end

--- @class raycastConfiguration
--- @field startX number
--- @field startY number
--- @field startZ number
--- @field endX number
--- @field endY number
--- @field endZ number
--- @field include_fluid boolean? optional (default false)
--- @field include_entity boolean? optional (default false)

--- @param configuration raycastConfiguration
--- @return raycastResult
function world.raycast(configuration) end

--- @class raycastConfigurationBlocksFromId
--- @field startX number
--- @field startY number
--- @field startZ number
--- @field endX number
--- @field endY number
--- @field endZ number
--- @field blocks number[] optional (default none)

--- @param configuration raycastConfigurationBlocksFromId
--- @return raycastResult
function world.raycastToBlocksFromId(configuration) end

--- @class raycastConfigurationBlocksFromIdentifier
--- @field startX number
--- @field startY number
--- @field startZ number
--- @field endX number
--- @field endY number
--- @field endZ number
--- @field blocks string[] optional (default none)

--- @param configuration raycastConfigurationBlocksFromIdentifier
--- @return raycastResult
function world.raycastToBlocksFromIdentifier(configuration) end

--- @class blockresults
--- @field pos blockpos
--- @field state block

--- @param box box
--- @return blockresults[]
--- @overload fun(min: blockpos, max: blockpos): blockresults[]
function world.getBlocksIsBox(box) end

--- @alias RayPoint vector3d|{x: number, y: number, z: number}

--- @class PointRaycastOptions
--- @field points RayPoint[] Targets in test order.
--- @field start? RayPoint Defaults to the player's eyes.
--- @field range? number Maximum distance in blocks, clamped to 0 through 128. Defaults to 128.

---Test block outlines and return the original one-based indices of unobstructed points in range.
--- @param config PointRaycastOptions
--- @return integer[]
function world.raycastVisiblePoints(config) end

---Stop at the first visible point in input order. Only block outlines obstruct rays.
--- @param config PointRaycastOptions
--- @return integer? index One-based index or nil if no point is visible.
function world.raycastFirstVisiblePoint(config) end

return world
