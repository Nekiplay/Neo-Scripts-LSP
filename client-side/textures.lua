--- @meta
local textures = {}

--- Build a client model from a matching sprite once at script startup.
--- Each nontransparent cell receives x,y (0–15) and RGBA (0–255).
--- Return block height or item half-thickness (0–8 in sixteenths of a block).
--- Zero, false and nil skip the cell. Starting and stopping reloads resources.
--- @param kind "item"|"block"
--- @param id string
--- @param callback fun(x:integer, y:integer, r:integer, g:integer, b:integer, a:integer):number|false|nil
--- @return boolean
function textures.relief(kind, id, callback) end

--- Replace a texture resource once at startup. Resource names omit textures/<kind>/ and .png.
--- Animated GIFs are supported for item and block sprites. Clearing reloads resources.
--- @param kind "block"|"item"|"entity"
--- @param name string
--- @param path string
--- @return boolean
function textures.replace(kind, name, path) end

return textures
