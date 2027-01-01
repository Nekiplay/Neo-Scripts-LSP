--- @meta
---
--- @class twoRenderer
--- @field mouseX number Current mouse x in GUI-scaled screen coordinates
--- @field mouseY number Current mouse y in GUI-scaled screen coordinates
--- @field leftMouseDown boolean Whether the left mouse button is down
--- @field rightMouseDown boolean Whether the right mouse button is down
--- @field screenWidth number GUI-scaled screen width
--- @field screenHeight number GUI-scaled screen height
local twoRenderer = {}

--- @class HudShaderOptions
--- @field textures? table<string,string> Up to eight named sampler paths.
--- @field params? number[]|{x:number,y:number,z:number,w:number} Defaults to zeros.
--- @field color? number[]|{r:number,g:number,b:number,a:number} Defaults to ones.
--- @field condition? fun():boolean Skip this frame when false.
--- @field under? boolean Before Minecraft GUI if true, after it by default.
--- @field radius? number Rectangle radius uniform in GUI units, default 0.
--- @field margin? number Extra scissor area in GUI units, default 32.

--- @class HudShaderRequest: HudShaderOptions
--- @field source string|LuaShaderStages

--- Queue a shader for this frame. InSampler and SceneSampler read the frame before this pass.
--- @overload fun(source:string|LuaShaderStages|HudShaderRequest, x:number, y:number, width:number, height:number, options?:HudShaderOptions|fun():boolean):boolean, string?
--- @param source string|LuaShaderStages|HudShaderRequest GLSL, path, stages or request with inline options.
--- @param options? HudShaderOptions|fun():boolean
--- @return boolean success
--- @return string? error
function twoRenderer.renderShader(source, options) end

--- @class DrawShaderRequest
--- @field source string|LuaShaderStages GLSL or path.
--- @field prepass? string|LuaShaderStages Both passes read the original DepthSampler.
--- @field condition? fun(method:string):boolean False keeps the ordinary drawing.
--- @field textures? table<string,string>
--- @field params? number[]|{x:number,y:number,z:number,w:number}
--- @field color? number[]|{r:number,g:number,b:number,a:number}
--- @field radius? number
--- @field margin? number GUI only.
--- @field under? boolean GUI only.
--- @alias DrawShader string|LuaShaderStages|DrawShaderRequest

--- @class TextShaderRequest
--- @field prepass? string|LuaShaderStages Both passes can sample DepthSampler. With prepass, source reads its result in InSampler and the original glyph mask in SceneSampler.
--- @field source string|LuaShaderStages Fragment shader or file path.
--- @field condition? fun(text:string):boolean False leaves the normal text visible.
--- @field textures? table<string,string>
--- @field params? number[]|{x:number,y:number,z:number,w:number}
--- @field color? number[]|{r:number,g:number,b:number,a:number}
--- @field radius? number
--- @field margin? number GUI only.
--- @field under? boolean GUI only.

--- @class ItemShaderRequest
--- @field prepass? string|LuaShaderStages Both passes can sample DepthSampler.
--- @field source string|LuaShaderStages Fragment shader or file path.
--- @field condition? fun(stack:item,slot?:integer):boolean Slot is a menu index, hotbar index (0..8), offhand (40), or cursor (-1). Manual draws omit it.
--- @field textures? table<string,string>
--- @field params? number[]|{x:number,y:number,z:number,w:number}
--- @field color? number[]|{r:number,g:number,b:number,a:number}
--- @field radius? number
--- @field margin? number GUI only.
--- @field under? boolean GUI only.

--- Apply a shader to active container slots, the carried stack, and the visible HUD hotbar and offhand.
--- @param shader string|LuaShaderStages|ItemShaderRequest
--- @return boolean success
--- @return string? error
function twoRenderer.renderInventoryShader(shader) end

--- @class scale
--- @field width number
--- @field height number

--- @return scale
function twoRenderer.getWindowScale() end

--- @param text string
--- @return number
function twoRenderer.getTextWidth(text) end

--- @param x number
--- @param y number
--- @param text string
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param shadow boolean?
--- @param scale number?
--- @param shader? string|LuaShaderStages|TextShaderRequest
--- @return boolean
--- @return string? error
function twoRenderer.renderText(x, y, text, red, green, blue, alpha, shadow, scale, shader) end

--- @param path string
--- @param x number
--- @param y number
--- @param width number
--- @param height number
--- @param u number?
--- @param v number?
--- @param regionWidth number?
--- @param regionHeight number?
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderImage(path, x, y, width, height, u, v, regionWidth, regionHeight, shader) end

---Draw a texture handle with normalized UV corners. Defaults to the whole texture.
---@param texture TextureHandle
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@param u0? number
---@param v0? number
---@param u1? number
---@param v1? number
---@return boolean drawn
function twoRenderer.renderTexture(texture, x, y, width, height, u0, v0, u1, v1) end

---Draw a GUI atlas sprite by identifier, such as minecraft:mob_effect/speed.
---@param id string
---@param x integer
---@param y integer
---@param width integer
---@param height integer
---@return boolean submitted
function twoRenderer.renderSprite(id, x, y, width, height) end

--- @param x number @left
--- @param y number @top
--- @param width number
--- @param height number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderRect(x, y, width, height, red, green, blue, alpha, shader) end

--- @param x1 number
--- @param y1 number
--- @param x2 number
--- @param y2 number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @param thickness number?
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderLine(x1, y1, x2, y2, red, green, blue, alpha, thickness, shader) end

--- Draws a polygon using a single options table with named coordinates.
--- @param options {points: {x: number, y: number}[], red?: number, green?: number, blue?: number, alpha?: number}
--- @return boolean?
--- @param shader? DrawShader
function twoRenderer.renderPolygon(options, shader) end

--- @param x number
--- @param y number
--- @param itemStack item @LuaItemStack or ItemStack
--- @param scale number?
--- @param owner entity?
--- @param decorations boolean?
--- @param shader? string|LuaShaderStages|ItemShaderRequest
--- @return boolean
--- @return string? error
function twoRenderer.renderItemStack(x, y, itemStack, scale, owner, decorations, shader) end

--- Draw a JSON model or Minecraft player armor centered at the given coordinates.
--- Use minecraft:player_armor or minecraft:player_slim_armor for native armor layers.
--- Their armor and leggings texture slots default to diamond.
--- @param x number
--- @param y number
--- @param model string|BlockPackModel|ItemPackModel Model ID, JSON path or block/item model. Generated item layers rotate with extruded edges.
--- @param textures? table<string,string> Texture slot names mapped to active pack IDs (mypack:block/marble) or local PNG paths.
--- @param size? number GUI pixels per model unit (default 32).
--- @param yaw? number Y rotation in degrees.
--- @param pitch? number X rotation in degrees.
--- @param roll? number Z rotation in degrees.
--- @param shader? string|LuaShaderStages|HudShaderRequest Optional mask shader.
--- @return boolean? success
--- @return string? error
function twoRenderer.renderModel(x, y, model, textures, size, yaw, pitch, roll, shader) end

---@class TooltipLine
---@field text string Plain text in visual order.
---@field width integer Width in GUI pixels.
---@field sourceIndex integer Original line number before wrapping, starting at 1.
---@field draw fun(x:integer, y:integer, shadow?:boolean):boolean Draw styled glyphs during this callback only.

---@class TooltipLayout
---@field x integer Requested anchor X.
---@field y integer Requested anchor Y.
---@field lines TooltipLine[] Wrapped rows in display order.
---@field lineHeight integer Recommended vertical spacing.

---@class TooltipStyle
---@field draw? fun(tooltip:TooltipLayout) Replaces all default drawing. Use the surrounding 2D renderer.
---@field showItem? boolean Show the default item preview. Defaults to true for stacks.
---@field background? integer ARGB
---@field border? integer ARGB
---@field accent? integer ARGB
---@field maxWidth? integer Maximum text width in GUI pixels.

---Draw a styled item tooltip or custom lines near the pointer.
---@param x integer
---@param y integer
---@param content item|string[]
---@param style? TooltipStyle
---@return boolean drawn
function twoRenderer.renderTooltip(x, y, content, style) end

--- @param x number
--- @param y number
--- @param radius number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderCircle(x, y, radius, red, green, blue, alpha, shader) end

--- @param x number
--- @param y number
--- @param outerRadius number
--- @param innerRadius number
--- @param startAngle number @radians
--- @param endAngle number @radians
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderArc(x, y, outerRadius, innerRadius, startAngle, endAngle, red, green, blue, alpha, shader) end

--- @param x number
--- @param y number
--- @param outerRadius number
--- @param innerRadius number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderRing(x, y, outerRadius, innerRadius, red, green, blue, alpha, shader) end

--- @param x number
--- @param y number
--- @param radius number
--- @param startAngle number @radians
--- @param endAngle number @radians
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderSector(x, y, radius, startAngle, endAngle, red, green, blue, alpha, shader) end

--- @param x number
--- @param y number
--- @param outerRadius number
--- @param thickness number
--- @param startAngle number @radians
--- @param endAngle number @radians
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
--- @param shader? DrawShader
function twoRenderer.renderArcStroke(x, y, outerRadius, thickness, startAngle, endAngle, red, green, blue, alpha, shader) end

--- A vector, named coordinates or an indexed pair in x, y order.
--- @alias ScreenDrawPoint vector3d|{x: number, y: number}|number[]

--- Draws a connected path.
--- @param points ScreenDrawPoint[] 2–1024 points in drawing order.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @param closed? boolean Connect the last point to the first. Defaults to false.
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderPolyline(points, red, green, blue, alpha, width, closed, shader) end

--- Draws a triangle.
--- @param x1 number Vertex 1 x in GUI pixels.
--- @param y1 number Vertex 1 y in GUI pixels.
--- @param x2 number Vertex 2 x in GUI pixels.
--- @param y2 number Vertex 2 y in GUI pixels.
--- @param x3 number Vertex 3 x in GUI pixels.
--- @param y3 number Vertex 3 y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderTriangle(x1, y1, x2, y2, x3, y3, red, green, blue, alpha, width, shader) end

--- Fills a triangle.
--- @param x1 number Vertex 1 x in GUI pixels.
--- @param y1 number Vertex 1 y in GUI pixels.
--- @param x2 number Vertex 2 x in GUI pixels.
--- @param y2 number Vertex 2 y in GUI pixels.
--- @param x3 number Vertex 3 x in GUI pixels.
--- @param y3 number Vertex 3 y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderTriangleFilled(x1, y1, x2, y2, x3, y3, red, green, blue, alpha, shader) end

--- Draws a quadrilateral.
--- @param x1 number Vertex 1 x in GUI pixels.
--- @param y1 number Vertex 1 y in GUI pixels.
--- @param x2 number Vertex 2 x in GUI pixels.
--- @param y2 number Vertex 2 y in GUI pixels.
--- @param x3 number Vertex 3 x in GUI pixels.
--- @param y3 number Vertex 3 y in GUI pixels.
--- @param x4 number Vertex 4 x in GUI pixels.
--- @param y4 number Vertex 4 y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, p4: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderQuad(x1, y1, x2, y2, x3, y3, x4, y4, red, green, blue, alpha, width, shader) end

--- Fills a quadrilateral.
--- @param x1 number Vertex 1 x in GUI pixels.
--- @param y1 number Vertex 1 y in GUI pixels.
--- @param x2 number Vertex 2 x in GUI pixels.
--- @param y2 number Vertex 2 y in GUI pixels.
--- @param x3 number Vertex 3 x in GUI pixels.
--- @param y3 number Vertex 3 y in GUI pixels.
--- @param x4 number Vertex 4 x in GUI pixels.
--- @param y4 number Vertex 4 y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, p4: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderQuadFilled(x1, y1, x2, y2, x3, y3, x4, y4, red, green, blue, alpha, shader) end

--- Fills a convex polygon.
--- @param points ScreenDrawPoint[] 3–1024 vertices in perimeter order.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderConvexPolyFilled(points, red, green, blue, alpha, shader) end

--- Draws a quadratic Bézier curve.
--- @param x1 number Start x in GUI pixels.
--- @param y1 number Start y in GUI pixels.
--- @param x2 number Control point 1 x in GUI pixels.
--- @param y2 number Control point 1 y in GUI pixels.
--- @param x3 number End x in GUI pixels.
--- @param y3 number End y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderBezierQuadratic(x1, y1, x2, y2, x3, y3, red, green, blue, alpha, width, shader) end

--- Draws a cubic Bézier curve.
--- @param x1 number Start x in GUI pixels.
--- @param y1 number Start y in GUI pixels.
--- @param x2 number Control point 1 x in GUI pixels.
--- @param y2 number Control point 1 y in GUI pixels.
--- @param x3 number Control point 2 x in GUI pixels.
--- @param y3 number Control point 2 y in GUI pixels.
--- @param x4 number End x in GUI pixels.
--- @param y4 number End y in GUI pixels.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(p1: ScreenDrawPoint, p2: ScreenDrawPoint, p3: ScreenDrawPoint, p4: ScreenDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderBezierCubic(x1, y1, x2, y2, x3, y3, x4, y4, red, green, blue, alpha, width, shader) end

--- Draws an ellipse.
--- @param cx number Center x in GUI pixels.
--- @param cy number Center y in GUI pixels.
--- @param rx number Positive local X radius.
--- @param ry number Positive local Y radius.
--- @param rotationDegrees? number Degrees, default 0.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(center: ScreenDrawPoint, rx: number, ry: number, rotationDegrees?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderEllipse(cx, cy, rx, ry, rotationDegrees, red, green, blue, alpha, width, shader) end

--- Fills an ellipse.
--- @param cx number Center x in GUI pixels.
--- @param cy number Center y in GUI pixels.
--- @param rx number Positive local X radius.
--- @param ry number Positive local Y radius.
--- @param rotationDegrees? number Degrees, default 0.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @overload fun(center: ScreenDrawPoint, rx: number, ry: number, rotationDegrees?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderEllipseFilled(cx, cy, rx, ry, rotationDegrees, red, green, blue, alpha, shader) end

--- Draws a regular polygon.
--- @param cx number Center x in GUI pixels.
--- @param cy number Center y in GUI pixels.
--- @param radius number Positive distance from center to a vertex.
--- @param sides integer Side count, clamped to 3–512.
--- @param rotationDegrees? number Degrees, default 0.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @param width? number Stroke width in pixels, clamped to 1–256. Defaults to 1.
--- @overload fun(center: ScreenDrawPoint, radius: number, sides: integer, rotationDegrees?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, width?: number, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderNgon(cx, cy, radius, sides, rotationDegrees, red, green, blue, alpha, width, shader) end

--- Fills a regular polygon.
--- @param cx number Center x in GUI pixels.
--- @param cy number Center y in GUI pixels.
--- @param radius number Positive distance from center to a vertex.
--- @param sides integer Side count, clamped to 3–512.
--- @param rotationDegrees? number Degrees, default 0.
--- @param red? integer 0–255, default 255.
--- @param green? integer 0–255, default 255.
--- @param blue? integer 0–255, default 255.
--- @param alpha? integer 0–255, default 255. Zero is transparent.
--- @overload fun(center: ScreenDrawPoint, radius: number, sides: integer, rotationDegrees?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function twoRenderer.renderNgonFilled(cx, cy, radius, sides, rotationDegrees, red, green, blue, alpha, shader) end
