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
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @param shadow boolean
--- @param scale number
--- @return boolean
function twoRenderer.renderText(x, y, text, red, green, blue, alpha, shadow, scale) end

--- @param path string
--- @param x number
--- @param y number
--- @param width number
--- @param height number
--- @param u number
--- @param v number
--- @param regionWidth number
--- @param regionHeight number
--- @return boolean
function twoRenderer.renderImage(path, x, y, width, height, u, v, regionWidth, regionHeight) end

--- @param x number
--- @param y number
--- @param width number
--- @param height number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderRect(x, y, width, height, red, green, blue, alpha) end

--- @param x1 number
--- @param y1 number
--- @param x2 number
--- @param y2 number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @param thickness number
--- @return boolean
function twoRenderer.renderLine(x1, y1, x2, y2, red, green, blue, alpha, thickness) end

--- @param points table
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderPolygon(points, red, green, blue, alpha) end

--- @param x number
--- @param y number
--- @param itemStack item
--- @param scale number
--- @return boolean
function twoRenderer.renderItemStack(x, y, itemStack, scale) end

--- Draws a filled circle using scanlines. Alpha is 0-255.
--- @param x number Center x
--- @param y number Center y
--- @param radius number Radius in GUI-scaled pixels
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderCircle(x, y, radius, red, green, blue, alpha) end

--- Draws a filled ring sector using non-overlapping scanlines. Angles are radians.
--- @param x number Center x
--- @param y number Center y
--- @param outerRadius number
--- @param innerRadius number
--- @param startAngle number Start angle in radians
--- @param endAngle number End angle in radians
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderArc(x, y, outerRadius, innerRadius, startAngle, endAngle, red, green, blue, alpha) end
--- @param x number
--- @param y number
--- @param text string
--- @param red number 0-255
--- @param green number 0-255
--- @param blue number 0-255
--- @param alpha number 0-255
--- @param shadow boolean?
--- @param scale number?
--- @return boolean
function twoRenderer.renderText(x, y, text, red, green, blue, alpha, shadow, scale) end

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
function twoRenderer.renderImage(path, x, y, width, height, u, v, regionWidth, regionHeight) end

--- @param x number @left
--- @param y number @top
--- @param width number
--- @param height number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderRect(x, y, width, height, red, green, blue, alpha) end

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
function twoRenderer.renderLine(x1, y1, x2, y2, red, green, blue, alpha, thickness) end

--- @param points table<number, table> @array of {x,y} points
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderPolygon(points, red, green, blue, alpha) end

--- @param x number
--- @param y number
--- @param itemStack item @LuaItemStack or ItemStack
--- @param scale number?
--- @param owner entity?
--- @param decorations boolean?
--- @return boolean
function twoRenderer.renderItemStack(x, y, itemStack, scale, owner, decorations) end

--- @param x number
--- @param y number
--- @param radius number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderCircle(x, y, radius, red, green, blue, alpha) end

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
function twoRenderer.renderArc(x, y, outerRadius, innerRadius, startAngle, endAngle, red, green, blue, alpha) end

--- @param x number
--- @param y number
--- @param outerRadius number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @return boolean
function twoRenderer.renderRing(x, y, outerRadius, innerRadius, red, green, blue, alpha) end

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
function twoRenderer.renderSector(x, y, radius, startAngle, endAngle, red, green, blue, alpha) end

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
function twoRenderer.renderArcStroke(x, y, outerRadius, thickness, startAngle, endAngle, red, green, blue, alpha) end

--- @param x1 number @or point/vector/table
--- @param y1 number
--- @param x2 number
--- @param y2 number
--- @param x3 number
--- @param y3 number
--- @param red number
--- @param green number
--- @param blue number
--- @param alpha number
--- @param width number?
--- @return boolean
function twoRenderer.renderTriangle(x1, y1, x2, y2, x3, y3, red, green, blue, alpha, width) end
function twoRenderer.renderTriangleFilled(x1, y1, x2, y2, x3, y3, red, green, blue, alpha) end
--- @param points table @array of points
function twoRenderer.renderPolyline(points, red, green, blue, alpha, width, closed) end
function twoRenderer.renderConvexPolyFilled(points, red, green, blue, alpha) end
function twoRenderer.renderBezierQuadratic(x1, y1, x2, y2, x3, y3, red, green, blue, alpha, width) end
function twoRenderer.renderBezierCubic(x1, y1, x2, y2, x3, y3, x4, y4, red, green, blue, alpha, width) end
function twoRenderer.renderEllipse(cx, cy, rx, ry, rotationDegrees, red, green, blue, alpha, width) end
function twoRenderer.renderEllipseFilled(cx, cy, rx, ry, rotationDegrees, red, green, blue, alpha) end
function twoRenderer.renderNgon(cx, cy, radius, sides, rotationDegrees, red, green, blue, alpha, width) end
function twoRenderer.renderNgonFilled(cx, cy, radius, sides, rotationDegrees, red, green, blue, alpha) end