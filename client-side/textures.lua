--- @meta
local textures = {}

---@class TextureHandle

---Looks up a live player skin, including players outside render distance.
---@param target string|LuaEntity Raw profile name or player entity.
---@return TextureHandle?
function textures.skin(target) end

--- @class TexturePixels
--- @field width integer Snapshot width in pixels.
--- @field height integer Snapshot height in pixels.
local TexturePixels = {}

--- Read zero-based coordinates from the top left. Outside the image returns nil.
--- @param x integer
--- @param y integer
--- @return integer? red
--- @return integer? green
--- @return integer? blue
--- @return integer? alpha
function TexturePixels:getPixel(x, y) end

--- Read a detached snapshot. Strings are texture names relative to textures/<kind>/ without .png.
--- @overload fun(kind:"block", target:block|string):TexturePixels?
--- @overload fun(kind:"item", target:LuaItemStack|LuaEntity|string):TexturePixels?
--- @overload fun(kind:"entity", target:LuaEntity|string):TexturePixels?
--- @param kind "block"|"item"|"entity"
--- @param target block|LuaItemStack|LuaEntity|string
--- @return TexturePixels?
function textures.pixels(kind, target) end

--- First-person sprite of the local player's held item. Defaults to main hand.
--- @param hand? "main"|"off"
--- @return TexturePixels?
function textures.heldPixels(hand) end

--- Edit the full PNG, including transparent pixels and all animation rows.
--- Return RGB or RGBA channels (0-255), or nil to leave the pixel unchanged.
--- @param kind "block"|"item"|"entity"
--- @param name string
--- @param callback fun(x:integer, y:integer, r:integer, g:integer, b:integer, a:integer, source:TexturePixels):(integer?, integer?, integer?, integer?)
--- @return boolean
function textures.edit(kind, name, callback) end

--- Bake the outer parts of a 64x64 player skin. Height is 0..2 model pixels.
--- Cached by player ID and skin until textures.clear() or script unload.
--- @param target "self"|LuaEntity
--- @param callback fun(x:integer, y:integer, r:integer, g:integer, b:integer, a:integer, skin:TexturePixels):number|false|nil
--- @return boolean ready
function textures.skinRelief(target, callback) end

--- Build a client model from a matching sprite once at script startup.
--- Each nontransparent cell receives x,y (0–15) and RGBA (0–255).
--- Return block height or item half-thickness (0–8 in sixteenths of a block).
--- Zero, false and nil skip the cell. Starting and stopping reloads resources.
--- @param kind "item"|"block"
--- @param id string
--- @param callback fun(x:integer, y:integer, r:integer, g:integer, b:integer, a:integer, grid:TexturePixels):number|false|nil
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
