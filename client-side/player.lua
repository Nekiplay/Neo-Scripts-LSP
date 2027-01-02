--- @meta
---
--- @class pet
--- @field name string?
--- @field type string
--- @field exp number
--- @field item string?
--- @field skin string?
--- @field tier string
--- @field uuid string
---
--- @class player
--- @field entity entity
--- @field inventory inventory
--- @field input input
--- @field network network
--- @field fishHook entity? The nature of a fish taking the bait when the line is cast
local player = {}

---Remaining air in ticks, clamped to zero while drowning.
---@return integer
function player.getOxygen() end

---Air capacity in ticks. Returns zero outside a world.
---@return integer
function player.getMaxOxygen() end


---Get ScoreBoard lines
--- @return string[]
function player.getScoreBoardLines() end

---Get the level Scoreboard object (local changes, visible only to this player)
--- @return scoreboard
function player.getScoreboard() end

--- @class tab
--- @field header string
--- @field footer string
--- @field body string[]

---Get Tab
--- @return tab
function player.getTab() end

--- @class boosbar
--- @field uuid string
--- @field name string
--- @field percent number 0-1
--- @field color string
--- @field overlay string
--- @field shouldCreateFog boolean
--- @field shouldDarkenScreen boolean
--- @field shouldPlayBossMusic boolean

---Get BossBars
--- @return boosbar[]
function player.getBossBar() end

--- Show a local message above the hotbar.
--- @param text string|LuaComponent|LuaComponentBuilder
function player.actionBar(text) end

--- Show a centered title on the local screen.
--- @param title string|LuaComponent|LuaComponentBuilder
--- @param subtitle? string|LuaComponent|LuaComponentBuilder Omit to clear the previous subtitle.
function player.title(title, subtitle) end

---Add local message
--- @param text string -- message
--- @return boolean Return true if success
function player.addMessage(text) end

---Set camera rotation with wrapped yaw and pitch limited to [-90, 90].
--- @param yaw number
--- @param pitch number
--- @return boolean? success False when a screen is open or no player is available.
function player.setRotation(yaw, pitch) end

---Set server side player rotation
--- @param yaw number
--- @param pitch number
--- @param movementCorrection? boolean Defaults to true.
--- @param silentMovementCorrection? boolean Requires movementCorrection. Defaults to false.
--- @param priority? integer Defaults to 1.
--- @return boolean? success
function player.setSilentRotation(yaw, pitch, movementCorrection, silentMovementCorrection, priority) end

player.setServerRotation = player.setSilentRotation

--- Send message to server
--- @param text string -- message
--- @return boolean Return true if success
function player.sendMessage(text) end

---Send command
--- @param text string -- message
--- @return boolean Return true if success
function player.sendCommand(text) end

--- Get player possition
--- @return vector3d Player postion
function player.getPos() end

--- Get player possition
--- @return vector3d Player postion
function player.getPosition() end

--- Get player rotation
--- @return rotation Player rotation
function player.getRotation() end

--- Get player server side rotation
--- @return rotation Player rotation
function player.getSilentRotation() end

player.getServerRotation = player.getSilentRotation

--- Check if player has custom serverside rotation
--- @return boolean
function player.isSilentRotating() end

--- Get player name
--- @return string Player name
function player.getName() end

--- Check is player sneaking
--- @return boolean
function player.isSneaking() end

--- Check is player sprinting
--- @return boolean
function player.isSprinting() end

--- Check is player is on ground
--- @return boolean
function player.isOnGround() end

--- Check is visible entity
--- @param entity entity
--- @return boolean
function player.isHasLineOfSight(entity) end

--- Swing player hand
--- @param hand boolean? true for swing off hand
--- @return boolean
function player.swingHand(hand) end

--- Get player eye postion
--- @return vector3d
function player.getEyePosition(hand) end

--- Get player eye postion
--- @param title string Toast title
--- @param message string Toast message
--- @param time number Toast showing time in (ms)
--- @return boolean
function player.addToast(title, message, time) end

--- Get player eye postion
--- @param yaw number Player yaw
--- @param pitch number Player pitch
--- @return vector3d
function player.getDirectionFromYawPitch(yaw, pitch) end

--- @param distance number
--- @return raycastResult
function player.raycast(distance) end

--- @class BlockAimPoint
--- @field yaw number
--- @field pitch number
--- @field location vector3d

--- @class EntityAimPoint : BlockAimPoint
--- @field distance number Distance from the eyes to this hit.

--- @class VisibleEntity
--- @field entity entity
--- @field angles EntityAimPoint[]

--- @class VisibleBlock
--- @field pos blockpos
--- @field identifier string
--- @field state block
--- @field angles BlockAimPoint[]

---Return all sampled visible aim points per target, nearest hitbox first. Longer scans do not extend reach.
--- @param distance? number Up to 128 blocks. Defaults to the smaller of 2.99 and entity reach.
--- @return VisibleEntity[]
function player.getVisibleEntities(distance) end

---Return one visible aim point per target, nearest hitbox first. Longer scans do not extend reach.
--- @param distance? number Up to 128 blocks. Defaults to the smaller of 2.99 and entity reach.
--- @return VisibleEntity[]
function player.getReachableEntities(distance) end

---Scan all directions for visible blocks. Each row groups hits at one block position.
--- @param distance? number Up to 128 blocks. Defaults to block reach.
--- @return VisibleBlock[]
function player.getVisibleBlocks(distance) end

---Scan all directions for visible blocks matching this ID. Each row groups hits at one block position.
--- @param identifier string
--- @param distance? number Up to 128 blocks. Defaults to block reach.
--- @return VisibleBlock[]
function player.getVisibleBlocksFromIdentifier(identifier, distance) end

---Scan all directions for visible blocks matching any listed ID. Each row groups hits at one block position.
--- @param identifiers string[]
--- @param distance? number Up to 128 blocks. Defaults to block reach.
--- @return VisibleBlock[]
function player.getVisibleBlocksFromIdentifiers(identifiers, distance) end

---Open a local menu with a copy of the inventory. Changes stay on the client.
--- @overload fun(type: MenuType, title?: string, rows?: integer): LuaContainer?
--- @param options MenuOptions
--- @return LuaContainer? menu Nil if the screen cannot open.
function player.openContainer(options) end

---Open a local menu with a copy of the inventory. Changes stay on the client.
--- @overload fun(type: MenuType, title?: string, rows?: integer): LuaContainer?
--- @param options MenuOptions
--- @return LuaContainer? menu Nil if the screen cannot open.
function player.openMenu(options) end

---Return the active Lua menu, or nil for ordinary screens.
--- @return LuaContainer?
function player.getOpenContainer() end

---Open a local prompt. Done triggers registerSignUpdate in this script. Escape cancels.
--- @param lines? string[] Up to four initial lines, indexed from 1.
--- @param tag? any Passed back as event.tag.
--- @return integer? id Nil if opening failed.
function player.openSign(lines, tag) end

---Open a local prompt. Done triggers registerSignUpdate in this script. Escape cancels.
--- @param lines? string[] Up to four initial lines, indexed from 1.
--- @param tag? any Passed back as event.tag.
--- @return integer? id Nil if opening failed.
function player.openSignEditor(lines, tag) end

--- @return boolean
function player.clearTitle() end

--- @param fadeIn integer
--- @param stay integer
--- @param fadeOut integer
--- @return boolean
function player.setTitleTimes(fadeIn, stay, fadeOut) end

--- @param header string|LuaComponent|LuaComponentBuilder
--- @param footer string|LuaComponent|LuaComponentBuilder
--- @return boolean
function player.setTabHeaderFooter(header, footer) end

--- @param title string|LuaComponent|LuaComponentBuilder
--- @param lines table
--- @return boolean
function player.setSidebar(title, lines) end

--- @return boolean
function player.clearSidebar() end

--- @param id string
--- @return boolean
function player.stopSound(id) end

--- @param pos vector3d|table
--- @return boolean
function player.setCompassTarget(pos) end

--- @param weather string
--- @return boolean
function player.setWeather(weather) end

--- @param ticks integer
--- @return boolean
function player.setTime(ticks) end

--- @param id string
--- @param pos vector3d|table
--- @param count? integer
--- @param offset? vector3d|table
--- @param speed? number
--- @return boolean
function player.sendParticle(id, pos, count, offset, speed) end

--- @return boolean
function player.closeInventory() end

--- @param item any
--- @return number
function player.getCooldown(item) end

--- @param item any
--- @return integer
function player.countItem(item) end

--- @param item any
--- @param amount? number
--- @return boolean
function player.hasItem(item, amount) end

--- @param radius number
--- @return entity[]
function player.getNearbyPlayers(radius) end

--- @param distance? number
--- @return vector3d?
function player.getTargetBlock(distance) end

--- @param distance? number
--- @return entity?
function player.getTargetEntity(distance) end

--- @return string
function player.getLocale() end

--- @return integer
function player.getPing() end

--- Read a signed or writable book, defaulting to the main hand.
--- @param book? item
--- @return LuaBookEvent?
function player.readBook(book) end

--- Display a written book, a page list or a table with title, author and pages.
--- @param book LuaBookOptions|item|string|table
--- @return boolean
function player.openBook(book) end

--- @param title string|LuaComponent|LuaComponentBuilder
--- @param description any
--- @param item? any
--- @return boolean
function player.sendToast(title, description, item) end

--- @param options table
--- @return table
function player.createBossBar(options) end

--- @param delay integer
--- @param callback function
--- @return table
function player.runLater(delay, callback) end

--- @param delay integer
--- @param period integer
--- @param callback function
--- @return table
function player.runRepeating(delay, period, callback) end

--- @param callback function
--- @return boolean
function player.runSync(callback) end

--- @param callback function
--- @return table
function player.runAsync(callback) end

--- Open a local book editor. Listen with registerBookUpdate.
--- @param pages? string[]
--- @param tag? any
--- @return boolean
function player.openBookEditor(pages, tag) end

return player
