---@meta

---@class KeybindPressEvent
---@field name string Binding ID, e.g. key.drop.
---@field key string Localized key or button label.
---@field mouse boolean
---@field ctrl boolean
---@field shift boolean
---@field alt boolean
---@field mouseX integer
---@field mouseY integer
---@field screen? string Current screen class name.

---Fires once per matching binding on press. Return false to consume the input.
---@param callback fun(event: KeybindPressEvent):boolean|table|nil
---@return boolean
function registerKeybindPress(callback) end
---@param callback function
---@return boolean
function unregisterKeybindPress(callback) end
onKeybindPress = registerKeybindPress
registerKeybindPressCallback = registerKeybindPress
unregisterKeybindPressCallback = unregisterKeybindPress

---@class ScreenRenderEvent
---@field renderer twoRenderer Valid only during this callback.
---@field mouseX integer Scaled GUI coordinates.
---@field mouseY integer
---@field isCurrent fun():boolean True while this exact screen is still open.
---@field screen string Simple screen class name, e.g. InventoryScreen or ContainerScreen.
---@field className string Fully qualified screen class name.
---@field title string Plain text screen title, including custom chest names.
---@field container boolean True for inventory and container screens.
---@field inventory boolean True for the player inventory in survival or creative mode.
---@field chest boolean True for chest menus, including server menus using ChestMenu.

---Runs before drawing a screen each frame. Returning false hides it without blocking input.
---@param callback fun(event: ScreenRenderEvent): boolean|table|nil
---@return boolean
function registerScreenRender(callback) end

---@param callback function
---@return boolean
function unregisterScreenRender(callback) end
onScreenRender = registerScreenRender
registerScreenRenderCallback = registerScreenRender
unregisterScreenRenderCallback = unregisterScreenRender

---@class HotbarRenderEvent
---@field renderer twoRenderer Valid only during this callback.
---@field selected integer Selected slot from 0 to 8.

---Return false to replace the vanilla item hotbar.
---@param callback fun(event: HotbarRenderEvent):boolean|table|nil
---@return boolean
function registerHotbarRender(callback) end
---@param callback function
---@return boolean
function unregisterHotbarRender(callback) end
onHotbarRender = registerHotbarRender
registerHotbarRenderCallback = registerHotbarRender
unregisterHotbarRenderCallback = unregisterHotbarRender

---@class ScoreboardLineEvent
---@field index integer Visible sidebar row, starting at 1.
---@field text string Row label including team prefix and suffix.

---Return replacement text or assign event.text. Scores are unchanged.
---@param callback fun(event: ScoreboardLineEvent):string|nil
---@return boolean
function registerScoreboardLine(callback) end
---@param callback function
---@return boolean
function unregisterScoreboardLine(callback) end
onScoreboardLine = registerScoreboardLine
registerScoreboardLineCallback = registerScoreboardLine
unregisterScoreboardLineCallback = unregisterScoreboardLine

---@type string
currentScriptName = nil

---Registers a function that will be executed when the script is unloaded.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerUnloadCallback(callback) end

--- @class particle
--- @field id number
--- @field position vector3d

---Registers a function that will be executed when a particle spawns.
--- @param callback fun(particle: particle)
--- @return boolean
function registerSpawnParticle(callback) end

---Registers a function that will be executed when an inventory item changes.
--- @param callback fun(slot: number, item: item?)
--- @return boolean
function registerInventoryItemChange(callback) end

--- @class useblock
--- @field hand string
--- @field blockpos blockpos

---Registers a function that will be executed when a block is used.
--- @param callback fun(info: useblock)
--- @return boolean
function registerUseBlock(callback) end

--- @class attackblock
--- @field hand string
--- @field blockpos blockpos
--- @field direction direction

---Registers a function that will be executed when a block is attacked.
--- @param callback fun(info: attackblock)
--- @return boolean
function registerAttackBlock(callback) end

---Registers a function that is called every game tick.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerClientTick(callback) end

---Registers a function that is called after a game tick.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerClientTickPost(callback) end

---Registers a function that is called before a game tick.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerClientTickPre(callback) end

--- @class blockupdate
--- @field position blockpos
--- @field old block?
--- @field new block?

---Registers a function that is called when a block is updated.
--- @param callback fun(info: blockupdate)
--- @return boolean
function registerBlockUpdate(callback) end

---Registers a function that is needed for 3D rendering.
--- @param callback fun(ctx: worldRenderer)
--- @return boolean
function registerWorldRenderer(callback) end

---Registers a function that is needed for 2D rendering.
---@param callback fun(ctx: twoRenderer)
function register2DRenderer(callback) end

---Registers a function that is triggered when the keyboard and mouse are pressed.
---Uses GLFW key codes on both 26.2 and 26.3. Enter = 257, keypad Enter = 335, Backspace = 259, Escape = 256.
---Mouse buttons use 0 for left, 1 for right and 2 for middle.
--- @param callback fun(key: number, action: string)
--- @return boolean
function registerKeyEvent(callback) end

---Receives one Unicode code point as text after keyboard layout processing.
---On 26.3 a registered listener enables SDL text input. Check your widget's focus before accepting text.
---Return false to consume the character before Minecraft handles it.
---@param callback fun(text: string): boolean?
---@return boolean
function registerCharTypedEvent(callback) end

---Remove the same function passed to registerCharTypedEvent.
---@param callback fun(text: string): boolean?
---@return boolean
function unregisterCharTypedEvent(callback) end

---Registers a function that is triggered when a chat message is received.
--- @param callback fun(text: string, overlay: boolean, json: string)
--- @return boolean
function registerMessageEvent(callback) end

---Registers a function that is triggered when a message is sent.
--- @param callback fun(message: string)
--- @return boolean
function registerSendMessageEvent(callback) end

---Registers a function that is triggered when a command is sent.
--- @param callback fun(command: string)
--- @return boolean
function registerSendCommandEvent(callback) end

---Registers a function that is triggered when ImGui is being rendered.
--- @param callback fun()
--- @return boolean
function registerImGuiRenderEvent(callback) end

---Registers a function that is triggered when ImGui is created context.
--- @param callback fun()
--- @return boolean
function registerImGuiInitEvent(callback) end

---Registers a function that is triggered when server-side rotation is detected.
--- @param callback fun(yaw: number?, pitch: number?)
--- @return boolean
function registerServerSideRotationEvent(callback) end

---Registers a function that is triggered when a server-side teleport is detected.
--- @param callback fun(x: number?, y: number?, z: number?)
--- @return boolean
function registerServerSideTeleportEvent(callback) end

---Registers a function that is triggered when a server send new time.
--- @param callback fun(dayTime: number, gameTime: number, tickDayTime: boolean)
--- @return boolean
function registerServerSetTimeEvent(callback) end

--- @class soundevent
--- @field name string
--- @field position vector3d
--- @field pitch number
--- @field volume number


---Registers a function that is triggered when a server send new sound.
--- @param callback fun(info: soundevent)
--- @return boolean
function registerSoundPlay(callback) end

---Registers a function that is triggered when a server send new title.
--- @param callback fun(text: string, isSubtitle: boolean)
--- @return boolean
function registerTitleEvent(callback) end

---Registers a function that is triggered when a server send action bar.
--- @param callback fun(text: string)
--- @return boolean
function registerActionBarEvent(callback) end

---Called when the script is invoked through the /lua command (load or toggle).
--- @class lua_invoke_info
--- @field command string "load" or "toggle"
--- @field was_loaded boolean Whether the script was already loaded
--- @field executor string Name of the player that ran the command

---Registers a function that is called when the script is invoked through /lua.
--- @param callback fun(info: lua_invoke_info) Callback function
--- @return boolean
function registerLuaInvokeCallback(callback) end

---Called when the client sends a movement packet. Return false to cancel.
--- @class player_send_movement_event
--- @field has_position boolean Whether the packet contains position data
--- @field x number? Target x position
--- @field y number? Target y position
--- @field z number? Target z position
--- @field has_rotation boolean Whether the packet contains rotation data
--- @field yaw number? Yaw rotation
--- @field pitch number? Pitch rotation
--- @field on_ground boolean On ground flag

---Registers a function that is triggered when a movement packet is sent.
--- @param callback fun(info: player_send_movement_event): boolean Return false to cancel
--- @return boolean
function registerPlayerSendMovementEvent(callback) end

---Registers a function that is triggered when a chunk is loaded. Return false to cancel.
--- @param callback fun(chunk: levelchunk): boolean Callback function
--- @return boolean
function registerChunkLoadEvent(callback) end

---Registers a function that is triggered when a chunk is unloaded.
--- @param callback fun(chunk: levelchunk): boolean Callback function
--- @return boolean
function registerChunkUnLoadEvent(callback) end

---Registers a function that is triggered when the level (world/server) changes.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerLevelChangeEvent(callback) end

---Custom packets server -> client (payload neoscripts:lua_packet, dispatched by server LuaEvents). Use packets lib to send.
---Aliases: registerCustomPacket, onPacket, registerClientPacket, registerServerPacket
---Exact channel: callback receives decoded JSON as Lua value (number|string|boolean|table). Wildcard "*" receives (channel, data).
---Examples: `registerPacket("balance", function(data) print(data.value) end)` / `packets.sendToServer("balance", 10)`
---@param channel string packet name, e.g. "balance" or "*" for all channels
---@param callback fun(data:any)|fun(channel:string, data:any) Callback
---@return boolean
function registerPacket(channel, callback) end
function registerCustomPacket(channel, callback) end
function onPacket(channel, callback) end
function registerClientPacket(channel, callback) end
function registerServerPacket(channel, callback) end

-- ============================================
-- UNREGISTER FUNCTIONS
-- ============================================

--- @param callback function
--- @return boolean
function unregisterSpawnParticle(callback) end

--- @param callback function
--- @return boolean
function unregisterInventoryItemChange(callback) end

--- @param callback function
--- @return boolean
function unregisterUseBlock(callback) end

--- @param callback function
--- @return boolean
function unregisterAttackBlock(callback) end

--- @param callback function
--- @return boolean
function unregisterClientTick(callback) end

--- @param callback function
--- @return boolean
function unregisterClientTickPost(callback) end

--- @param callback function
--- @return boolean
function unregisterClientTickPre(callback) end

--- @param callback function
--- @return boolean
function unregisterBlockUpdate(callback) end

--- @param callback function
--- @return boolean
function unregisterWorldRenderer(callback) end

--- @param callback function
--- @return boolean
function unregister2DRenderer(callback) end

--- @param callback function
--- @return boolean
function unregisterKeyEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterMessageEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterSendMessageEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterSendCommandEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterLuaInvokeCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterPlayerSendMovementEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterChunkLoadEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterChunkUnLoadEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterLevelChangeEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterImGuiRenderEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterServerSideRotationEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterServerSideTeleportEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterServerSetTimeEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterActionBarEvent(callback) end

--- @param callback function
--- @return boolean
function unregisterTitleEvent(callback) end

---Unregister custom packet handler. Aliases: unregisterCustomPacket, unregisterClientPacket, unregisterServerPacket
---@param channel string packet name
---@param callback function handler to remove
---@return boolean
function unregisterPacket(channel, callback) end
function unregisterCustomPacket(channel, callback) end
function unregisterClientPacket(channel, callback) end
function unregisterServerPacket(channel, callback) end

--- @param ... any
function print(...) end

-- ============================================
-- COMMANDS
-- ============================================

--- @class completeon
--- @field input string
--- @field fullInput string
local completeon = {}

--- Register a custom command.
--- @param name string Command name
--- @param callback fun(commandname: string, args: string[]) Callback function that receives command arguments as string
--- @param completeions fun(info: completeon)?: table
function registerCommand(name, callback, completeions) end

--- @class ClientEntityMoveEvent
--- @field entity entity
--- @field from vector3d
--- @field to vector3d

---Observe position changes at the end of the client tick.
--- @param callback fun(event: ClientEntityMoveEvent)
--- @return boolean
function registerEntityMove(callback) end

---Remove a previously registered EntityMove handler.
--- @param callback fun(event: ClientEntityMoveEvent)
--- @return boolean
function unregisterEntityMove(callback) end


--- @class ClientEntityEquipmentUpdateEvent
--- @field entity entity
--- @field slot string Equipment slot such as HEAD or MAINHAND.
--- @field previous item
--- @field item item

---Observe a change to one equipment slot. Both stacks are copies.
--- @param callback fun(event: ClientEntityEquipmentUpdateEvent)
--- @return boolean
function registerEntityEquipmentUpdate(callback) end

---Remove a previously registered EntityEquipmentUpdate handler.
--- @param callback fun(event: ClientEntityEquipmentUpdateEvent)
--- @return boolean
function unregisterEntityEquipmentUpdate(callback) end


--- @class ClientEntityEffectUpdateEvent
--- @field entity entity
--- @field action 'added'|'updated'|'removed'
--- @field type string Effect ID.
--- @field amplifier integer
--- @field duration integer Remaining ticks at the last observation.

---Observe effect changes. Normal countdown does not trigger an update.
--- @param callback fun(event: ClientEntityEffectUpdateEvent)
--- @return boolean
function registerEntityEffectUpdate(callback) end

---Remove a previously registered EntityEffectUpdate handler.
--- @param callback fun(event: ClientEntityEffectUpdateEvent)
--- @return boolean
function unregisterEntityEffectUpdate(callback) end


--- @class ClientEntityClickEvent
--- @field entity entity
--- @field action 'attack'|'use'
--- @field hand 'MAIN_HAND'|'OFF_HAND'
--- @field hit_pos? vector3d World-space hit point when available.

---Check an attack or interaction before sending it. Return false to cancel.
--- @param callback fun(event: ClientEntityClickEvent): boolean?
--- @return boolean
function registerEntityClick(callback) end

---Remove a previously registered EntityClick handler.
--- @param callback fun(event: ClientEntityClickEvent): boolean?
--- @return boolean
function unregisterEntityClick(callback) end


--- @class ClientSignUpdateEvent
--- @field player entity
--- @field world world
--- @field id integer Prompt ID returned by openSign.
--- @field tag? any Value supplied to openSign.
--- @field lines string[] All four submitted lines, indexed from 1 to 4.

---Receive a sign submitted to this script. Read the first line with tonumber(event.lines[1]).
--- @param callback fun(event: ClientSignUpdateEvent)
--- @return boolean
function registerSignUpdate(callback) end

---Remove a previously registered SignUpdate handler.
--- @param callback fun(event: ClientSignUpdateEvent)
--- @return boolean
function unregisterSignUpdate(callback) end

registerSignUpdateCallback = registerSignUpdate
unregisterSignUpdateCallback = unregisterSignUpdate
registerSignSubmit = registerSignUpdate
unregisterSignSubmit = unregisterSignUpdate
registerSignSubmitCallback = registerSignUpdate
unregisterSignSubmitCallback = unregisterSignUpdate

--- @class ClientInventoryEvent
--- @field player entity
--- @field world world
--- @field containerId integer
--- @field container LuaContainer Compare this handle with the window you opened.
--- @field action string

--- @class slotclickevent
--- @field player? entity
--- @field world? world
--- @field containerId? integer
--- @field container? LuaContainer
--- @field action? string
--- @field slot integer Zero-based slot or -999 outside the window.
--- @field button integer
--- @field clickType integer
--- @field item? item Stack in the clicked slot.
--- @field carried? item Cursor stack.

---Return false to cancel a screen slot action before Minecraft processes it.
---Ordinary screens report slot, button and clickType. Direct inventory.leftClick/rightClick calls bypass this event.
--- @param callback fun(event: slotclickevent): boolean?
--- @return boolean
function registerSlotClick(callback) end

---Remove a previously registered SlotClick handler.
--- @param callback fun(event: slotclickevent): boolean?
--- @return boolean
function unregisterSlotClick(callback) end

registerSlotClickCallback = registerSlotClick
unregisterSlotClickCallback = unregisterSlotClick

--- @class ClientItemMoveEvent : ClientInventoryEvent
--- @field fromSlot integer -1 for cursor, -2 for automatic selection.
--- @field toSlot integer -1 for cursor, -2 for automatic selection.
--- @field button integer
--- @field item? item
--- @field target? item

---Check a requested transfer in a local Lua menu. Return false to cancel.
--- @param callback fun(event: ClientItemMoveEvent): boolean?
--- @return boolean
function registerItemMove(callback) end

---Remove a previously registered ItemMove handler.
--- @param callback fun(event: ClientItemMoveEvent): boolean?
--- @return boolean
function unregisterItemMove(callback) end

registerItemMoveCallback = registerItemMove
unregisterItemMoveCallback = unregisterItemMove

--- @class ClientItemDropEvent : ClientInventoryEvent
--- @field slot integer
--- @field count integer
--- @field wholeStack boolean
--- @field item item

---Check a requested drop in a local Lua menu. Return false to cancel.
--- @param callback fun(event: ClientItemDropEvent): boolean?
--- @return boolean
function registerItemDrop(callback) end

---Remove a previously registered ItemDrop handler.
--- @param callback fun(event: ClientItemDropEvent): boolean?
--- @return boolean
function unregisterItemDrop(callback) end

registerItemDropCallback = registerItemDrop
unregisterItemDropCallback = unregisterItemDrop

--- @class ClientAnvilEvent : ClientInventoryEvent
--- @field name string Current or proposed text.
--- @field item? item Left input.
--- @field material? item Right input.

--- @class ClientAnvilRenameEvent : ClientAnvilEvent
--- @field previousName string Last accepted text.

---Check a proposed name on each edit. Use registerAnvilResult for confirmation. Return false to cancel.
--- @param callback fun(event: ClientAnvilRenameEvent): boolean?
--- @return boolean
function registerAnvilRename(callback) end

---Remove a previously registered AnvilRename handler.
--- @param callback fun(event: ClientAnvilRenameEvent): boolean?
--- @return boolean
function unregisterAnvilRename(callback) end

registerAnvilRenameCallback = registerAnvilRename
unregisterAnvilRenameCallback = unregisterAnvilRename

--- @class ClientAnvilResultEvent : ClientAnvilEvent
--- @field slot integer Output slot 2.
--- @field button integer
--- @field result item
--- @field cost integer Level cost.

---Check an attempt to take the result before the enchantment check. Return false to cancel.
--- @param callback fun(event: ClientAnvilResultEvent): boolean?
--- @return boolean
function registerAnvilResult(callback) end

---Remove a previously registered AnvilResult handler.
--- @param callback fun(event: ClientAnvilResultEvent): boolean?
--- @return boolean
function unregisterAnvilResult(callback) end

registerAnvilResultCallback = registerAnvilResult
unregisterAnvilResultCallback = unregisterAnvilResult

--- @class ClientAnvilEnchantEvent : ClientAnvilResultEvent
--- @field book item
--- @field enchantments table<string, integer> Result levels by enchantment ID.
--- @field changes table<string, integer> Added or upgraded levels.

---Check a book upgrade before consuming inputs and levels. Return false to cancel.
--- @param callback fun(event: ClientAnvilEnchantEvent): boolean?
--- @return boolean
function registerAnvilEnchant(callback) end

---Remove a previously registered AnvilEnchant handler.
--- @param callback fun(event: ClientAnvilEnchantEvent): boolean?
--- @return boolean
function unregisterAnvilEnchant(callback) end

registerAnvilEnchantCallback = registerAnvilEnchant
unregisterAnvilEnchantCallback = unregisterAnvilEnchant

--- @class ClientDamageEvent
--- @field entity entity Victim.
--- @field player? entity Present for player victims.
--- @field attacker? entity Causing entity.
--- @field direct? entity Direct source, e.g. an arrow.
--- @field source string Damage source ID.
--- Minecraft sends the client a damage notification without an amount.

--- @param callback fun(event: ClientDamageEvent): boolean|string|table|nil
--- @return boolean
function registerEntityDamage(callback) end
--- @param callback function
--- @return boolean
function unregisterEntityDamage(callback) end
onEntityDamage = registerEntityDamage
registerEntityDamageCallback = registerEntityDamage
unregisterEntityDamageCallback = unregisterEntityDamage

--- @param callback fun(event: ClientDamageEvent): boolean|string|table|nil
--- @return boolean
function registerPlayerDamage(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerDamage(callback) end
onPlayerDamage = registerPlayerDamage
registerPlayerDamageCallback = registerPlayerDamage
unregisterPlayerDamageCallback = unregisterPlayerDamage

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerChat(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerChat(callback) end
onPlayerChat = registerPlayerChat
registerPlayerChatCallback = registerPlayerChat
unregisterPlayerChatCallback = unregisterPlayerChat

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerCommand(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerCommand(callback) end
onPlayerCommand = registerPlayerCommand
registerPlayerCommandCallback = registerPlayerCommand
unregisterPlayerCommandCallback = unregisterPlayerCommand

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerInventoryClose(callback) end
--- @param callback function
--- @return boolean
function unregisterInventoryClose(callback) end
onInventoryClose = registerInventoryClose
registerInventoryCloseCallback = registerInventoryClose
unregisterInventoryCloseCallback = unregisterInventoryClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeInventoryClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeInventoryClose(callback) end
onBeforeInventoryClose = registerBeforeInventoryClose
registerBeforeInventoryCloseCallback = registerBeforeInventoryClose
unregisterBeforeInventoryCloseCallback = unregisterBeforeInventoryClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerChestClose(callback) end
--- @param callback function
--- @return boolean
function unregisterChestClose(callback) end
onChestClose = registerChestClose
registerChestCloseCallback = registerChestClose
unregisterChestCloseCallback = unregisterChestClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeChestClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeChestClose(callback) end
onBeforeChestClose = registerBeforeChestClose
registerBeforeChestCloseCallback = registerBeforeChestClose
unregisterBeforeChestCloseCallback = unregisterBeforeChestClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerAnvilClose(callback) end
--- @param callback function
--- @return boolean
function unregisterAnvilClose(callback) end
onAnvilClose = registerAnvilClose
registerAnvilCloseCallback = registerAnvilClose
unregisterAnvilCloseCallback = unregisterAnvilClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeAnvilClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeAnvilClose(callback) end
onBeforeAnvilClose = registerBeforeAnvilClose
registerBeforeAnvilCloseCallback = registerBeforeAnvilClose
unregisterBeforeAnvilCloseCallback = unregisterBeforeAnvilClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerHopperClose(callback) end
--- @param callback function
--- @return boolean
function unregisterHopperClose(callback) end
onHopperClose = registerHopperClose
registerHopperCloseCallback = registerHopperClose
unregisterHopperCloseCallback = unregisterHopperClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeHopperClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeHopperClose(callback) end
onBeforeHopperClose = registerBeforeHopperClose
registerBeforeHopperCloseCallback = registerBeforeHopperClose
unregisterBeforeHopperCloseCallback = unregisterBeforeHopperClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerShulkerClose(callback) end
--- @param callback function
--- @return boolean
function unregisterShulkerClose(callback) end
onShulkerClose = registerShulkerClose
registerShulkerCloseCallback = registerShulkerClose
unregisterShulkerCloseCallback = unregisterShulkerClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeShulkerClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeShulkerClose(callback) end
onBeforeShulkerClose = registerBeforeShulkerClose
registerBeforeShulkerCloseCallback = registerBeforeShulkerClose
unregisterBeforeShulkerCloseCallback = unregisterBeforeShulkerClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerSignClose(callback) end
--- @param callback function
--- @return boolean
function unregisterSignClose(callback) end
onSignClose = registerSignClose
registerSignCloseCallback = registerSignClose
unregisterSignCloseCallback = unregisterSignClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBeforeSignClose(callback) end
--- @param callback function
--- @return boolean
function unregisterBeforeSignClose(callback) end
onBeforeSignClose = registerBeforeSignClose
registerBeforeSignCloseCallback = registerBeforeSignClose
unregisterBeforeSignCloseCallback = unregisterBeforeSignClose

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerSystemMessage(callback) end
--- @param callback function
--- @return boolean
function unregisterSystemMessage(callback) end
onSystemMessage = registerSystemMessage
registerSystemMessageCallback = registerSystemMessage
unregisterSystemMessageCallback = unregisterSystemMessage

--- Read the pages when opening a book.
--- @param callback fun(event: LuaBookEvent): boolean|table|nil
--- @return boolean
function registerBookOpen(callback) end
--- @param callback function
--- @return boolean
function unregisterBookOpen(callback) end
onBookOpen = registerBookOpen
registerBookOpenCallback = registerBookOpen
unregisterBookOpenCallback = unregisterBookOpen

--- Receive pages on save or signing.
--- @param callback fun(event: LuaBookEvent): boolean|table|nil
--- @return boolean
function registerBookUpdate(callback) end
--- @param callback function
--- @return boolean
function unregisterBookUpdate(callback) end
onBookUpdate = registerBookUpdate
registerBookUpdateCallback = registerBookUpdate
unregisterBookUpdateCallback = unregisterBookUpdate

--- Receive pages when saving an unsigned book.
--- @param callback fun(event: LuaBookEvent): boolean|table|nil
--- @return boolean
function registerBookEdit(callback) end
--- @param callback function
--- @return boolean
function unregisterBookEdit(callback) end
onBookEdit = registerBookEdit
registerBookEditCallback = registerBookEdit
unregisterBookEditCallback = unregisterBookEdit

--- Receive pages and the title when signing.
--- @param callback fun(event: LuaBookEvent): boolean|table|nil
--- @return boolean
function registerBookSign(callback) end
--- @param callback function
--- @return boolean
function unregisterBookSign(callback) end
onBookSign = registerBookSign
registerBookSignCallback = registerBookSign
unregisterBookSignCallback = unregisterBookSign

onBookRead = onBookOpen
registerBookRead = registerBookOpen
unregisterBookRead = unregisterBookOpen

globals = {}

--- Registers a mouse button callback. Return false to consume the event.
--- Buttons are 0 (left), 1 (right), and 2 (middle).
--- Actions are "Press", "Release", and "Repeat".
--- @param callback fun(button: number, action: string, mouseX: number, mouseY: number): boolean|nil
--- @return boolean
function registerMouseButtonEvent(callback) end

--- @param callback fun(button: number, action: string, mouseX: number, mouseY: number): boolean|nil
--- @return boolean
function unregisterMouseButtonEvent(callback) end

---@alias HudElement
---| "all"
---| "health"
---| "hunger"
---| "armor"
---| "air"
---| "mount"
---| "hotbar"
---| "xpbar"
---| "xplevel"
---| "jumpbar"
---| "locator"
---| "scoreboard"
---| "tab"
---| "bossbar"
---| "crosshair"
---| "effects"
---| "actionbar"
---| "title"
---| "chat"
---| "itemname"
---| "spectator"
---| "debug"
---| "subtitles"
---| "camera"
---| "sleep"
---| "demo"
---| "textures"
---| "spyglass"
---| "vignette"
---| "portal"
---| "confusion"
---| "saving"
---@class HudTabPlayer
---@field profileName string Raw profile name for textures.skin().
---@field showHat boolean Whether the outer head layer is enabled.
---@field name string Formatted tab name.
---@field latency integer Ping in milliseconds.

---@class HudSidebarRow
---@field name string Formatted team and player name.
---@field score string Formatted score or empty if hidden.

---@class HudSidebar
---@field title string
---@field rows HudSidebarRow[] Up to 15 visible rows in display order.

---@class HudRenderEvent
---@field hideEffect fun(id: string): boolean Hide one vanilla HUD effect icon this frame. Defaults to the minecraft namespace.
---@field getTabPlayers fun(): HudTabPlayer[]|nil Ordered list when the player list key is down and no screen is open.
---@field getSidebar fun(): HudSidebar|nil Active team sidebar or general sidebar.
---@field firstPerson boolean
---@field heldItem item? Copy of the main-hand stack, nil for an empty hand.
---@field actionBar string? Formatted message while active.
---@field actionBarTicks integer? Remaining display time in ticks.
---@field pinItemName fun(distanceFromBottom?:integer) Keep the held name visible and lift the action bar. Default 70 GUI pixels.
---@field renderer twoRenderer Valid only during this callback.
---@field hide fun(element: HudElement) Hide for this frame only.
---@field health number
---@field maxHealth number
---@field absorption number
---@field hunger integer
---@field armor integer
---@field xp number Progress from 0 to 1.
---@field level integer

---@param callback fun(event: HudRenderEvent)
function registerHudRender(callback) end
---@param callback fun(event: HudRenderEvent)
function unregisterHudRender(callback) end
onHudRender = registerHudRender
registerHudRenderCallback = registerHudRender
unregisterHudRenderCallback = unregisterHudRender

---@class HudTextPart
---@field font string Font resource ID or description.
---@field message string Editable text with the original style.
---@field privateUse boolean Contains private-use Unicode characters.
---@field withoutPrivateUse string Text with private-use characters removed.

---@class HudTextEvent
---@field source "actionbar"|"title"|"subtitle"|"bossbar"|"scoreboard"
---@field message string Complete unformatted text.
---@field parts HudTextPart[] Edit individual messages in place to preserve styles.

---Return false to hide the text or a string for a plain replacement.
---@param callback fun(event: HudTextEvent):boolean|string|nil
function registerHudText(callback) end
---@param callback function
function unregisterHudText(callback) end
onHudText = registerHudText
registerHudTextCallback = registerHudText
unregisterHudTextCallback = unregisterHudText

---@class HudTextureEvent
---@field id string Full-screen overlay texture ID.
---@field alpha number
---@field renderer twoRenderer Only valid during this callback.

---Return false to skip the original overlay.
---@param callback fun(event: HudTextureEvent):boolean|nil
function registerHudTexture(callback) end
---@param callback function
function unregisterHudTexture(callback) end
onHudTexture = registerHudTexture
registerHudTextureCallback = registerHudTexture
unregisterHudTextureCallback = unregisterHudTexture

---@class HandRenderEvent
---@field hand "main"|"off" Logical hand.
---@field side "left"|"right" Physical arm.
---@field empty boolean True for the bare arm.
---@field item item? Copy of the displayed stack, nil for a bare arm.
---@field using boolean Currently using this hand.
---@field partialTick number Fraction of a game tick.
---@field equip number Writable lowering amount, 0 raised to 1 lowered.
---@field swing number Writable vanilla swing progress. Set to 0 for a custom curve.
---@field setSwingDuration fun(ticks:number):number Set visual duration for this frame and return progress, 0 when idle.
---@field translate fun(x:number,y:number,z:number) Right, up, toward the camera.
---@field rotate fun(pitch:number,yaw:number,roll:number) Local XYZ rotations in degrees.
---@field scale fun(x:number,y?:number,z?:number) One uniform factor or three nonzero factors.

---Called before the first-person hand and item draw. Return false to skip this hand.
---@param callback fun(event:HandRenderEvent):boolean|nil
function registerHandRender(callback) end
---@param callback function
function unregisterHandRender(callback) end
onHandRender = registerHandRender
registerHandRenderCallback = registerHandRender
unregisterHandRenderCallback = unregisterHandRender
