--- @meta

--- @class BlockPackModel
--- @field id string Namespaced resource ID, e.g. minecraft:block/stone_stairs_inner
--- @field json string Original model file before parent inheritance
--- @field parent? string Direct parent model ID
--- @field textures table<string, string> Effective texture keys including inherited textures
--- @field elements? table[] Model elements in local model coordinates
--- @field x integer X rotation in degrees
--- @field y integer Y rotation in degrees
--- @field z integer Z rotation in degrees
--- @field uvlock boolean
--- @field group integer Matching multipart part, starting at 1
--- @field weight integer Relative weight within the group

--- @class block
--- @field texture string? Client PNG resource ID for the particle sprite of this block state.
--- @field texture_pack string? ID of the active pack supplying this PNG.
--- @field model? BlockPackModel First matching client resource pack model
--- @field models? BlockPackModel[] All matching parts and weighted alternatives
--- @field id number Block id
--- @field name string Block name
--- @field tranlation_id string Block translation id like "block.minecraft.lever"
--- @field translation_id string Alias for tranlation_id
--- @field identifier string Block translation id like "minecraft:lever"
--- @field type string Block type
--- @field hardness number
--- @field blast_resistance number
--- @field is_solid boolean
--- @field is_liquid boolean
--- @field is_air boolean
--- @field age integer? Crop age (writable, only for crop blocks)
--- @field delay integer? Repeater delay 1-4 (writable, only for repeaters)
--- @field locked boolean? Check if repeater locked (writable, only for repeaters)
--- @field power integer? Redstone wire power 0-15 (writable, only for redstone wires)
--- @field facing direction? Block direction (writable via direction or string, only for directional blocks)
--- @field face string? Attach face "floor", "wall" or "ceiling" (writable, only for walled blocks like torches/levers)
--- @field lit boolean? Check if redstone torch lit (writable, only for redstone torches)
--- @field mode string? Comporator mode "compare"/"subtract" (read only, only for comparators)
--- @field extended boolean? Check if piston extended (writable, only for pistons)
--- @field layers integer? Get count snow layers (writable 1-8, only for snow layers)
--- @field is_still boolean? Check if block water logged (only for water and water logged blocks)
--- @field properties block_properties All block state properties (readable and writable by property name)
local block = {}

--- Resolve the particle sprite of this block state. Works with mod namespaces and resource pack overrides.
--- @return string? texture Full resource ID such as minecraft:textures/block/stone.png, or nil without a client PNG.
function block.getTexture() end

--- @return BlockPackModel? model Unavailable on a dedicated server
function block.getModel() end

--- @return BlockPackModel[]? models All matching client models
function block.getModels() end
