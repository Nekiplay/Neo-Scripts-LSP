--- @meta
---
--- @class worldRenderer
local worldRenderer = {}

--- Minecraft reverse Z. "visible" or true tests against opaque terrain before translucent glass.
--- @alias OutlineDepth "visible"|"always"|"never"|"less"|"lequal"|"equal"|"notequal"|"greater"|"gequal"|boolean

--- @class BlockShaderSelection
--- @field blocks string[] Block registry IDs sharing one silhouette.
--- @field radius? integer Positive radius from the camera block, default 16. Limited to loaded terrain.
--- @field depth? OutlineDepth|fun():OutlineDepth Optional for block_outline, mob_outline and outline. Default "always". Mobs and drops share the last active mode.
--- @field model? "resource"|"vanilla"|"cube"|boolean Default "resource" (true) uses pack geometry with baked fallback. "vanilla" uses base parts or the original dragon egg. "cube" (false) draws a full cube.
--- @field separate? boolean Assign distinct per-block RGB labels for GLSL edge detection, default false.

--- @class LuaShaderStages
--- @field vertex? string Vertex GLSL or path. Defaults to the screen triangle.
--- @field fragment? string Required for graphics.
--- @field geometry? string Triangle geometry shader.
--- @field tess_control? string Three vertices per patch. Requires tess_evaluation.
--- @field tess_evaluation? string Requires tess_control.
--- @field compute? string Standalone 8x8 compute pass. Input sampler binding 0, output rgba8 image binding 1.
--- @field vert? string
--- @field frag? string
--- @field geom? string
--- @field tesc? string
--- @field tese? string
--- @field comp? string

--- @class LuaSkyFaces
--- @field left string
--- @field front string
--- @field right string
--- @field back string
--- @field up string
--- @field down string

--- @class LuaShaderRequest
--- @field source string|LuaShaderStages|LuaSkyFaces Image, GLSL, stage table or six images for sky.
--- @field prepass? string Optional held_outline fragment GLSL or path. Both stages must be strings. The first reads the mask from InSampler. The second reads its RGBA8 output from InSampler and the original mask from SceneSampler.
--- @field textures? table<string,string> Up to eight additional sampler2D names mapped to image paths.
--- @field layout? "auto"|"repeat"|"cross" Sky layout.
--- @field condition? fun(...):boolean Called without arguments for sky and world.
--- @field select? function Color selector for item, held and mob outlines.
--- @field blocks? string[] Block identifiers for the block target.
--- @field radius? integer Block selection radius.
--- @field depth? OutlineDepth|fun():OutlineDepth Optional for block_outline, mob_outline and outline. Default "always". Mobs and drops share the last active mode.
--- @field model? "resource"|"vanilla"|"cube"|boolean Default "resource" (true) uses pack geometry with baked fallback. "vanilla" uses base parts or the original dragon egg. "cube" (false) draws a full cube.
--- @field separate? boolean Use individual block labels.

--- Applies a GLSL fragment shader or an image file for one world-render frame.
--- Pass GLSL text beginning with #version 330 or a path relative to the game directory.
--- The callback runs during world extraction. Screen shaders expose InSampler.
--- The "world" target also exposes DepthSampler. Return true when accepted,
--- or false and a message when loading or compilation fails.
--- @param target worldRendererTarget | "hands" | "players" | "mobs" | "player_armor" | "horse_armor" | "saddle" | "items" | "held" | "third_person_held" | "ground" | "sky" | "map" | any
--- @param source LuaShaderRequest|string|LuaShaderStages Prefer a request table with a source field.
--- @param option? string|function|BlockShaderSelection Sky layout, outline selector or block selection.
--- @param condition? fun(target: LuaEntity|LuaItemStack, hand?: "main"|"off"): boolean Additional Lua condition.
--- @return boolean success
--- @return string? error
--- A selector can return color 0xRRGGBB and optional outline thickness from 0.0 to 1.0.
--- @overload fun(target: "outline"|"item"|"drop"|"item_outline"|"io", source: string|LuaShaderStages, select: fun(stack: LuaItemStack): boolean | integer, condition?: fun(stack: LuaItemStack): boolean): boolean, string?
--- @overload fun(target: "mob_outline"|"mob"|"mo", source: string|LuaShaderStages, select: fun(mob: LuaEntity): boolean | integer, condition?: fun(mob: LuaEntity): boolean): boolean, string?
--- @overload fun(target: "held_outline"|"held_item"|"held_o", source: string|LuaShaderStages, select: fun(stack: LuaItemStack, hand: "main" | "off"): boolean | integer, condition?: fun(stack: LuaItemStack, hand: "main" | "off"): boolean): boolean, string?
--- @overload fun(target: "block_outline"|"block"|"blocks"|"bo", source: string|LuaShaderStages, selection: BlockShaderSelection, condition?: fun(state: block, pos: blockpos): boolean): boolean, string?
--- @overload fun(target: "player_armor"|"horse_armor"|"saddle", source: string|LuaShaderStages, option?: string, condition?: fun(stack: LuaItemStack, owner: LuaEntity): boolean): boolean, string?
--- @overload fun(target: "sky", source: string|LuaShaderStages, option?: "auto"|"repeat"|"cross"): boolean, string?
--- @overload fun(target: "world"|"screen"|"post", source: string|LuaShaderStages, condition: fun(): boolean): boolean, string?
--- @overload fun(target: "world"|"screen"|"post", source: string|LuaShaderStages, option: nil, condition: fun(): boolean): boolean, string?
--- @overload fun(target: LuaEntity, source: string, option?: string, condition?: fun(entity: LuaEntity): boolean): boolean, string?
function worldRenderer.renderShader(target, source, option, condition) end

--- @alias worldRendererTarget "block"|"blocks"|"bo"|"mob"|"mo"|"item"|"drop"|"item_outline"|"io"|"hand"|"arm"|"ho"|"held_item"|"held_o"|"hand_item"|"combined"|"screen"|"post"|"player"|"armor"|"horse"|"third_held"|"world" | "outline" | "block_outline" | "mob_outline" | "held_outline" | "hand_outline" | "hand_item_outline" | "map"


--- @param box box
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @param throughWalls boolean
--- @return boolean
--- @param shader? DrawShader
function worldRenderer.renderFilled(box, red, green, blue, alpha, throughWalls, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param radius number
--- @param segments number
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param throughWalls boolean
--- @return boolean
--- @overload fun(pos: vector3d, radius: number, segments: number, red: number, green: number, blue: number, alpha: number, throughWalls: boolean, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderFilledCircle(x, y, z, radius, segments, red, green, blue, alpha, throughWalls, shader) end

--- @param box box
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param lineWidth number
--- @param throughWalls boolean
--- @return boolean
--- @param shader? DrawShader
function worldRenderer.renderOutline(box, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param radius number
--- @param segments number
--- @param thickness number
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param throughWalls boolean
--- @return boolean
--- @overload fun(pos: vector3d, radius: number, segments: number, thickness: number, red: number, green: number, blue: number, alpha: number, throughWalls: boolean, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderOutlineCircle(x, y, z, radius, segments, thickness, red, green, blue, alpha, throughWalls, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param radius number
--- @param height number
--- @param segments number
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param throughWalls boolean
--- @return boolean
--- @overload fun(pos: vector3d, radius: number, height: number, segments: number, red: number, green: number, blue: number, alpha: number, throughWalls: boolean, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderCylinder(x, y, z, radius, height, segments, red, green, blue, alpha, throughWalls, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param radius number
--- @param segments number
--- @param rings number
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param throughWalls boolean
--- @return boolean
--- @overload fun(pos: vector3d, radius: number, segments: number, rings: number, red: number, green: number, blue: number, alpha: number, throughWalls: boolean, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderSphere(x, y, z, radius, segments, rings, red, green, blue, alpha, throughWalls, shader) end

--- @param points table
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param lineWidth? number Screen width in pixels. Defaults to 1.
--- @param throughWalls boolean
--- @return boolean
--- @param shader? DrawShader
function worldRenderer.renderLinesFromPoints(points, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param lineWidth? number Screen width in pixels. Defaults to 1.
--- @return boolean
--- @overload fun(pos: vector3d, red: number, green: number, blue: number, alpha: number, lineWidth: number, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderLineFromCursor(x, y, z, red, green, blue, alpha, lineWidth, shader) end

--- @param x number
--- @param y number
--- @param z number
--- @param id number
--- @param alpha? number
--- @return boolean
--- @overload fun(pos: vector3d, id: number, alpha?: number, shader?: DrawShader): boolean
--- @overload fun(pos: vector3d, blockstate: block, alpha?: number, shader?: DrawShader): boolean
--- @param shader? DrawShader
function worldRenderer.renderHologramBlock(x, y, z, id, alpha, shader) end

--- Draws an item with optional yaw, pitch and roll in degrees. Set spinDegreesPerSecond to 0 for a fixed orientation.
--- Omitted angles default to 0. Automatic spin is added to the chosen orientation.
--- @param x number
--- @param y number
--- @param z number
--- @param item item|string @LuaItemStack, ItemStack, or item registry id
--- @param scale? number
--- @param spinDegreesPerSecond? number Defaults to 45. Set to 0 to disable spin.
--- @param bob? number Vertical amplitude in blocks. Defaults to 0.08.
--- @param yaw? number Rotation around the Y axis in degrees.
--- @param pitch? number Rotation around the X axis in degrees.
--- @param roll? number Rotation around the Z axis in degrees.
--- @overload fun(pos: vector3d, item: item|string, scale?: number, spinDegreesPerSecond?: number, bob?: number, yaw?: number, pitch?: number, roll?: number, shader?: string|LuaShaderStages|ItemShaderRequest): boolean?, string?
--- @param shader? string|LuaShaderStages|ItemShaderRequest
--- @return boolean?
--- @return string? error
function worldRenderer.renderItemStack(x, y, z, item, scale, spinDegreesPerSecond, bob, yaw, pitch, roll, shader) end

--- Draw a JSON model or Minecraft player armor centered at the given coordinates.
--- Use minecraft:player_armor or minecraft:player_slim_armor for native armor layers.
--- Their armor and leggings texture slots default to diamond.
--- @param x number
--- @param y number
--- @param z number
--- @param model string|BlockPackModel|ItemPackModel Model ID, JSON path or block/item model. Generated item layers rotate with extruded edges.
--- @param textures? table<string,string> Texture slot names mapped to active pack IDs (mypack:block/marble) or local PNG paths.
--- @param scale? number Blocks per model unit (default 1).
--- @param yaw? number Y rotation in degrees.
--- @param pitch? number X rotation in degrees.
--- @param roll? number Z rotation in degrees.
--- @param throughWalls? boolean Defaults to false.
--- @param shader? string|LuaShaderStages|HudShaderRequest Optional mask shader.
--- @overload fun(pos: vector3d, model: string|BlockPackModel|ItemPackModel, textures?: table<string,string>, scale?: number, yaw?: number, pitch?: number, roll?: number, throughWalls?: boolean, shader?: string|LuaShaderStages|HudShaderRequest): boolean?, string?
--- @return boolean? success
--- @return string? error
function worldRenderer.renderModel(x, y, z, model, textures, scale, yaw, pitch, roll, throughWalls, shader) end

--- Draws text with optional yaw, pitch and roll in degrees.
--- Omit all three angles to face the camera. Pass 0, 0, 0 to lock the orientation to the world.
--- @param x number
--- @param y number
--- @param z number
--- @param text string
--- @param scale? number
--- @param red? number
--- @param green? number
--- @param blue? number
--- @param throughWalls? boolean Show through blocks. Defaults to true.
--- @param yaw? number Rotation around the Y axis in degrees.
--- @param pitch? number Rotation around the X axis in degrees.
--- @param roll? number Rotation around the Z axis in degrees.
--- @overload fun(pos: vector3d, text: string, scale?: number, red?: number, green?: number, blue?: number, throughWalls?: boolean, yaw?: number, pitch?: number, roll?: number, shader?: string|LuaShaderStages|TextShaderRequest): boolean?, string?
--- @param shader? string|LuaShaderStages|TextShaderRequest
--- @return boolean?
--- @return string? error
function worldRenderer.renderText(x, y, z, text, scale, red, green, blue, throughWalls, yaw, pitch, roll, shader) end

--- Draws a local image with optional yaw, pitch and roll in degrees.
--- Omit all three angles to face the camera. Pass 0, 0, 0 to lock the orientation to the world.
--- @param path string
--- @param x number
--- @param y number
--- @param z number
--- @param width number
--- @param height number
--- @param regionWidth? number
--- @param regionHeight? number
--- @param offsetX? number
--- @param offsetY? number
--- @param offsetZ? number
--- @param red? number
--- @param green? number
--- @param blue? number
--- @param alpha? number
--- @param throughWalls? boolean Show through blocks. Defaults to true.
--- @param yaw? number Rotation around the Y axis in degrees.
--- @param pitch? number Rotation around the X axis in degrees.
--- @param roll? number Rotation around the Z axis in degrees.
--- @overload fun(path: string, pos: vector3d, width: number, height: number, regionWidth?: number, regionHeight?: number, offsetX?: number, offsetY?: number, offsetZ?: number, red?: number, green?: number, blue?: number, alpha?: number, throughWalls?: boolean, yaw?: number, pitch?: number, roll?: number, shader?: DrawShader): boolean?
--- @return boolean?
--- @param shader? DrawShader
function worldRenderer.renderImage(path, x, y, z, width, height, regionWidth, regionHeight, offsetX, offsetY, offsetZ, red, green, blue, alpha, throughWalls, yaw, pitch, roll, shader) end

--- World position in blocks. Use a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20}.
--- @alias WorldDrawPoint vector3d|{x: number, y: number, z: number}|number[]

--- Draws a straight segment.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Vertex 1 x in blocks.
--- @param y1 number Vertex 1 y in blocks.
--- @param z1 number Vertex 1 z in blocks.
--- @param x2 number Vertex 2 x in blocks.
--- @param y2 number Vertex 2 y in blocks.
--- @param z2 number Vertex 2 z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderLine(x1, y1, z1, x2, y2, z2, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Draws a connected path.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param points WorldDrawPoint[] 2вЂ“1024 points in drawing order.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @param closed? boolean Connect the last point to the first. Defaults to false.
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderPolyline(points, red, green, blue, alpha, lineWidth, throughWalls, closed, shader) end

--- Draws a triangle.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Vertex 1 x in blocks.
--- @param y1 number Vertex 1 y in blocks.
--- @param z1 number Vertex 1 z in blocks.
--- @param x2 number Vertex 2 x in blocks.
--- @param y2 number Vertex 2 y in blocks.
--- @param z2 number Vertex 2 z in blocks.
--- @param x3 number Vertex 3 x in blocks.
--- @param y3 number Vertex 3 y in blocks.
--- @param z3 number Vertex 3 z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderTriangle(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Fills a triangle.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Vertex 1 x in blocks.
--- @param y1 number Vertex 1 y in blocks.
--- @param z1 number Vertex 1 z in blocks.
--- @param x2 number Vertex 2 x in blocks.
--- @param y2 number Vertex 2 y in blocks.
--- @param z2 number Vertex 2 z in blocks.
--- @param x3 number Vertex 3 x in blocks.
--- @param y3 number Vertex 3 y in blocks.
--- @param z3 number Vertex 3 z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderTriangleFilled(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha, throughWalls, shader) end

--- Draws a quadrilateral.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Vertex 1 x in blocks.
--- @param y1 number Vertex 1 y in blocks.
--- @param z1 number Vertex 1 z in blocks.
--- @param x2 number Vertex 2 x in blocks.
--- @param y2 number Vertex 2 y in blocks.
--- @param z2 number Vertex 2 z in blocks.
--- @param x3 number Vertex 3 x in blocks.
--- @param y3 number Vertex 3 y in blocks.
--- @param z3 number Vertex 3 z in blocks.
--- @param x4 number Vertex 4 x in blocks.
--- @param y4 number Vertex 4 y in blocks.
--- @param z4 number Vertex 4 z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, p4: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderOutlineQuad(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Fills a quadrilateral.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Vertex 1 x in blocks.
--- @param y1 number Vertex 1 y in blocks.
--- @param z1 number Vertex 1 z in blocks.
--- @param x2 number Vertex 2 x in blocks.
--- @param y2 number Vertex 2 y in blocks.
--- @param z2 number Vertex 2 z in blocks.
--- @param x3 number Vertex 3 x in blocks.
--- @param y3 number Vertex 3 y in blocks.
--- @param z3 number Vertex 3 z in blocks.
--- @param x4 number Vertex 4 x in blocks.
--- @param y4 number Vertex 4 y in blocks.
--- @param z4 number Vertex 4 z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, p4: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderQuadFilled(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4, red, green, blue, alpha, throughWalls, shader) end

--- Fills a convex polygon.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param points WorldDrawPoint[] 3вЂ“1024 vertices in perimeter order.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderConvexPolyFilled(points, red, green, blue, alpha, throughWalls, shader) end

--- Draws a quadratic BГ©zier curve.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Start x in blocks.
--- @param y1 number Start y in blocks.
--- @param z1 number Start z in blocks.
--- @param x2 number Control point 1 x in blocks.
--- @param y2 number Control point 1 y in blocks.
--- @param z2 number Control point 1 z in blocks.
--- @param x3 number End x in blocks.
--- @param y3 number End y in blocks.
--- @param z3 number End z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderBezierQuadratic(x1, y1, z1, x2, y2, z2, x3, y3, z3, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Draws a cubic BГ©zier curve.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x1 number Start x in blocks.
--- @param y1 number Start y in blocks.
--- @param z1 number Start z in blocks.
--- @param x2 number Control point 1 x in blocks.
--- @param y2 number Control point 1 y in blocks.
--- @param z2 number Control point 1 z in blocks.
--- @param x3 number Control point 2 x in blocks.
--- @param y3 number Control point 2 y in blocks.
--- @param z3 number Control point 2 z in blocks.
--- @param x4 number End x in blocks.
--- @param y4 number End y in blocks.
--- @param z4 number End z in blocks.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(p1: WorldDrawPoint, p2: WorldDrawPoint, p3: WorldDrawPoint, p4: WorldDrawPoint, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderBezierCubic(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Draws an ellipse.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x number Center x in blocks.
--- @param y number Center y in blocks.
--- @param z number Center z in blocks.
--- @param rx number Positive local X radius.
--- @param ry number Positive local Y radius.
--- @param yaw? number Degrees, default 0.
--- @param pitch? number Degrees, default 0. Use 90 for a horizontal shape.
--- @param roll? number Degrees, default 0.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(center: WorldDrawPoint, rx: number, ry: number, yaw?: number, pitch?: number, roll?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderEllipse(x, y, z, rx, ry, yaw, pitch, roll, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Fills an ellipse.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x number Center x in blocks.
--- @param y number Center y in blocks.
--- @param z number Center z in blocks.
--- @param rx number Positive local X radius.
--- @param ry number Positive local Y radius.
--- @param yaw? number Degrees, default 0.
--- @param pitch? number Degrees, default 0. Use 90 for a horizontal shape.
--- @param roll? number Degrees, default 0.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(center: WorldDrawPoint, rx: number, ry: number, yaw?: number, pitch?: number, roll?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderEllipseFilled(x, y, z, rx, ry, yaw, pitch, roll, red, green, blue, alpha, throughWalls, shader) end

--- Draws a regular polygon.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x number Center x in blocks.
--- @param y number Center y in blocks.
--- @param z number Center z in blocks.
--- @param radius number Positive distance from center to a vertex.
--- @param sides integer Side count, clamped to 3вЂ“512.
--- @param yaw? number Degrees, default 0.
--- @param pitch? number Degrees, default 0. Use 90 for a horizontal shape.
--- @param roll? number Degrees, default 0.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param lineWidth? number Stroke width in pixels, clamped to 1вЂ“256. Defaults to 1.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(center: WorldDrawPoint, radius: number, sides: integer, yaw?: number, pitch?: number, roll?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, lineWidth?: number, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderNgon(x, y, z, radius, sides, yaw, pitch, roll, red, green, blue, alpha, lineWidth, throughWalls, shader) end

--- Fills a regular polygon.
--- Each WorldDrawPoint accepts a vector3d, {x = 10, y = 65, z = 20} or {10, 65, 20} in blocks.
--- @param x number Center x in blocks.
--- @param y number Center y in blocks.
--- @param z number Center z in blocks.
--- @param radius number Positive distance from center to a vertex.
--- @param sides integer Side count, clamped to 3вЂ“512.
--- @param yaw? number Degrees, default 0.
--- @param pitch? number Degrees, default 0. Use 90 for a horizontal shape.
--- @param roll? number Degrees, default 0.
--- @param red? integer 0вЂ“255, default 255.
--- @param green? integer 0вЂ“255, default 255.
--- @param blue? integer 0вЂ“255, default 255.
--- @param alpha? integer 0вЂ“255, default 255. Zero is transparent.
--- @param throughWalls? boolean Show through solid blocks. Defaults to true.
--- @overload fun(center: WorldDrawPoint, radius: number, sides: integer, yaw?: number, pitch?: number, roll?: number, red?: integer, green?: integer, blue?: integer, alpha?: integer, throughWalls?: boolean, shader?: DrawShader): boolean?
--- @return boolean? true on submission, nil if rejected.
--- @param shader? DrawShader
function worldRenderer.renderNgonFilled(x, y, z, radius, sides, yaw, pitch, roll, red, green, blue, alpha, throughWalls, shader) end

--- Fills a quadrilateral from one array of four vectors or named coordinate tables.
--- @param points (vector3d|{x: number, y: number, z: number})[] Four vertices in perimeter order.
--- @param red? integer 0вЂ“255, default 0.
--- @param green? integer 0вЂ“255, default 0.
--- @param blue? integer 0вЂ“255, default 0.
--- @param alpha? integer 0вЂ“255, default 0. Supply a positive value for a visible face.
--- @param throughWalls? boolean Defaults to false.
--- @return boolean?
--- @param shader? DrawShader
function worldRenderer.renderQuad(points, red, green, blue, alpha, throughWalls, shader) end
