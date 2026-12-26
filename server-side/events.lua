---@meta

---@type string
currentScriptName = nil

--- @param ... any
function print(...) end

---Registers a function that will be executed when the script is unloaded.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerUnloadCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUnloadCallback(callback) end

-- ============================================
-- SERVER TICK EVENTS
-- ============================================

---Registers a function that is called every server tick (before the tick).
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerServerTick(callback) end

---Registers a function that is called before every server tick.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerServerTickPre(callback) end

---Registers a function that is called after every server tick.
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerServerTickPost(callback) end

---Registers a function that is called on every world tick (before the tick).
--- @param callback fun(world: serverworld) Callback function
--- @return boolean
function registerServerWorldTick(callback) end

---Registers a function that is called before every world tick.
--- @param callback fun(world: serverworld) Callback function
--- @return boolean
function registerServerWorldTickPre(callback) end

---Registers a function that is called after every world tick.
--- @param callback fun(world: serverworld) Callback function
--- @return boolean
function registerServerWorldTickPost(callback) end

-- ============================================
-- SERVER LIFECYCLE EVENTS
-- ============================================

---Registers a function that is called when the server (or world) is shutting down,
---while all worlds are still loaded and accessible. Called once per loaded world.
--- @param callback fun(world: serverworld) Callback function
--- @return boolean
function registerServerStoppingCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterServerTick(callback) end

--- @param callback function
--- @return boolean
function unregisterServerTickPre(callback) end

--- @param callback function
--- @return boolean
function unregisterServerTickPost(callback) end

--- @param callback function
--- @return boolean
function unregisterServerWorldTick(callback) end

--- @param callback function
--- @return boolean
function unregisterServerWorldTickPre(callback) end

--- @param callback function
--- @return boolean
function unregisterServerWorldTickPost(callback) end

--- @param callback function
--- @return boolean
function unregisterServerStoppingCallback(callback) end

---Registers a function that is called once after the server is fully loaded,
---on the first tick (after autoloaded scripts are executed).
--- @param callback fun() Callback function (no arguments)
--- @return boolean
function registerServerStartedCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterServerStartedCallback(callback) end

---Registers a function that is called when a world (dimension) is fully loaded.
---On server start it is called for each dimension after the ServerStarted event.
--- @param callback fun(world: serverworld) Callback function
--- @return boolean
function registerWorldLoadedCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterWorldLoadedCallback(callback) end

---Called when the script is invoked through the /slua command (load or toggle).
--- @class slua_invoke_info
--- @field command string "load" or "toggle"
--- @field was_loaded boolean Whether the script was already loaded
--- @field executor string Name of the player/console that ran the command

---Registers a function that is called when the script is invoked through /slua.
--- @param callback fun(info: slua_invoke_info) Callback function
--- @return boolean
function registerSluaInvokeCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterSluaInvokeCallback(callback) end

-- ============================================
-- PACKET EVENTS (neoscripts:lua_packet)
-- ============================================

---Custom packets client -> server (and optionally server -> client for integrated server).
---Dispatched by server LuaEvents via ServerPlayNetworking. Payload is JSON-serialized.
---Aliases: registerCustomPacket, onPacket, registerClientPacket, registerServerPacket
---Exact channel: callback receives (player, data) where data is decoded Lua value. Wildcard "*" receives (player, channel, data).
---Examples: server `registerPacket("balance", function(player, data) packets.sendToClient(player, "balance", {value=123}) end)` / client `packets.sendToServer("balance", 10)`
---@param channel string packet name, e.g. "balance" or "*" for all
---@param callback fun(player:entity, data:any)|fun(player:entity, channel:string, data:any) Callback
---@return boolean
function registerPacket(channel, callback) end
function registerCustomPacket(channel, callback) end
function onPacket(channel, callback) end
function registerClientPacket(channel, callback) end
function registerServerPacket(channel, callback) end

---@param channel string packet name
---@param callback function handler to remove
---@return boolean
function unregisterPacket(channel, callback) end
function unregisterCustomPacket(channel, callback) end
function unregisterClientPacket(channel, callback) end
function unregisterServerPacket(channel, callback) end

-- ============================================
-- INTERACTION EVENTS
-- ============================================

---Base fields shared by all interaction events.
--- @class server_interaction_event
--- @field player entity? Player that performed the action
--- @field world serverworld World where the action happened
--- @field hand string? Interaction hand ("MAINHAND" or "OFFHAND")

---Called when a player starts attacking (left click) a block. Return false to cancel.
--- @class server_attackblock_event : server_interaction_event
--- @field blockpos blockpos Attacked block position
--- @field direction direction Block face

---Registers a function that is triggered when a block is attacked.
--- @param callback fun(info: server_attackblock_event): boolean Return false to cancel
--- @return boolean
function registerAttackBlockCallback(callback) end

---Called when a player right clicks a block. Return false to cancel.
--- @class server_useblock_event : server_interaction_event
--- @field blockpos blockpos Used block position
--- @field blockstate blockstate Clicked state with its custom identifier for runtime blocks.
--- @field direction direction Block face

---Registers a function that is triggered when a block is used.
--- @param callback fun(info: server_useblock_event): boolean Return false to cancel
--- @return boolean
function registerUseBlockCallback(callback) end

---Called when a player uses an item on a block (before block processing). Return false to cancel.
--- @class server_useitemonblock_event : server_interaction_event
--- @field item item? Used item stack
--- @field blockpos blockpos Target block position
--- @field blockstate block Current state of the target block

---Registers a function that is triggered when an item is used on a block.
--- @param callback fun(info: server_useitemonblock_event): boolean Return false to cancel
--- @return boolean
function registerUseItemOnBlockCallback(callback) end

---Called when a player right clicks a block without an item in hand. Return false to cancel.
--- @class server_usewithoutitem_event : server_interaction_event
--- @field blockpos blockpos Target block position
--- @field blockstate block Current state of the target block

---Registers a function that is triggered when a block is used without an item.
--- @param callback fun(info: server_usewithoutitem_event): boolean Return false to cancel
--- @return boolean
function registerUseWithoutItemCallback(callback) end

---Called before a player breaks a block. Return false to cancel the break.
--- @class server_breakblock_event : server_interaction_event
--- @field blockpos blockpos Broken block position
--- @field blockstate block State of the broken block
--- @field blockentity blockentity? Block entity of the broken block, if present

---Registers a function that is triggered before a block is broken.
--- @param callback fun(info: server_breakblock_event): boolean Return false to cancel
--- @return boolean
function registerBreakBlockBeforeCallback(callback) end

---Registers a function that is triggered after a block is broken.
--- @param callback fun(info: server_breakblock_event)
--- @return boolean
function registerBreakBlockAfterCallback(callback) end

---Registers a function that is triggered when a block break is cancelled by another handler.
--- @param callback fun(info: server_breakblock_event)
--- @return boolean
function registerBreakBlockCancelCallback(callback) end

---Called when a player attacks (left click) an entity. Return false to cancel.
--- @class server_attackentity_event : server_interaction_event
--- @field entity entity Attacked entity
--- @field hit_pos vector3d? Hit location

---Registers a function that is triggered when an entity is attacked.
--- @param callback fun(info: server_attackentity_event): boolean Return false to cancel
--- @return boolean
function registerAttackEntityCallback(callback) end

---Called when a player right clicks an entity. Return false to cancel.
--- @class server_useentity_event : server_interaction_event
--- @field entity entity Interacted entity
--- @field hit_pos vector3d? Hit location

---Registers a function that is triggered when an entity is used.
--- @param callback fun(info: server_useentity_event): boolean Return false to cancel
--- @return boolean
function registerUseEntityCallback(callback) end

---Called when a player uses (right click) an item. Return false to cancel.
--- @class server_useitem_event : server_interaction_event
--- @field item item? Used item stack

---Registers a function that is triggered when an item is used.
--- @param callback fun(info: server_useitem_event): boolean Return false to cancel
--- @return boolean
function registerUseItemCallback(callback) end

---Called when a player uses an item (right click), before block and entity interaction. Return false to cancel.
--- @class server_useitemon_event : server_interaction_event
--- @field item item? Used item stack
--- @field blockpos blockpos Clicked block position
--- @field direction direction Clicked block face

---Registers a function that is triggered when an item is used on something.
--- @param callback fun(info: server_useitemon_event): boolean Return false to cancel
--- @return boolean
function registerUseItemOnCallback(callback) end

---Called when a player picks a block from the world (middle click). The callback may return an item to override the picked stack.
--- @class server_pickitemfromblock_event
--- @field player entity Player that picked the block
--- @field blockpos blockpos Picked block position
--- @field blockstate block Picked block state
--- @field include_data boolean Whether block entity data should be included

---Registers a function that is triggered when an item is picked from a block.
--- @param callback fun(info: server_pickitemfromblock_event): item? Return an item to override the picked stack
--- @return boolean
function registerPickItemFromBlockCallback(callback) end

---Called when a player picks an entity (middle click). The callback may return an item to override the picked stack.
--- @class server_pickitemfromentity_event
--- @field player entity Player that picked the entity
--- @field entity entity Picked entity
--- @field include_data boolean Whether entity data should be included

---Registers a function that is triggered when an item is picked from an entity.
--- @param callback fun(info: server_pickitemfromentity_event): item? Return an item to override the picked stack
--- @return boolean
function registerPickItemFromEntityCallback(callback) end

-- ============================================
-- UNREGISTER FUNCTIONS
-- ============================================

--- @param callback function
--- @return boolean
function unregisterAttackBlockCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseBlockCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseItemOnBlockCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseWithoutItemCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterBreakBlockBeforeCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterBreakBlockAfterCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterBreakBlockCancelCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterAttackEntityCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseEntityCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseItemCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterUseItemOnCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterPickItemFromBlockCallback(callback) end

--- @param callback function
--- @return boolean
function unregisterPickItemFromEntityCallback(callback) end

--- @class ServerEntityMoveEvent
--- @field entity entity
--- @field world serverworld
--- @field player? entity Present for player movement.
--- @field from vector3d
--- @field to vector3d

---Check movement before applying it. Return false to cancel.
--- @param callback fun(event: ServerEntityMoveEvent): boolean?
--- @return boolean
function registerEntityMove(callback) end

---Remove a previously registered EntityMove handler.
--- @param callback fun(event: ServerEntityMoveEvent): boolean?
--- @return boolean
function unregisterEntityMove(callback) end

registerEntityMoveCallback = registerEntityMove
unregisterEntityMoveCallback = unregisterEntityMove

--- @class ServerEntityEquipmentUpdateEvent
--- @field entity entity
--- @field world serverworld
--- @field slot string Equipment slot such as HEAD or MAINHAND.
--- @field previous item
--- @field item item

---Observe a change to one equipment slot. Both stacks are copies.
--- @param callback fun(event: ServerEntityEquipmentUpdateEvent)
--- @return boolean
function registerEntityEquipmentUpdate(callback) end

---Remove a previously registered EntityEquipmentUpdate handler.
--- @param callback fun(event: ServerEntityEquipmentUpdateEvent)
--- @return boolean
function unregisterEntityEquipmentUpdate(callback) end

registerEntityEquipmentUpdateCallback = registerEntityEquipmentUpdate
unregisterEntityEquipmentUpdateCallback = unregisterEntityEquipmentUpdate

--- @class ServerEntityEffectUpdateEvent
--- @field entity entity
--- @field world serverworld
--- @field action 'added'|'updated'|'removed'
--- @field type string Effect ID.
--- @field amplifier integer
--- @field duration integer Remaining ticks at the last observation.

---Observe effect changes. Normal countdown does not trigger an update.
--- @param callback fun(event: ServerEntityEffectUpdateEvent)
--- @return boolean
function registerEntityEffectUpdate(callback) end

---Remove a previously registered EntityEffectUpdate handler.
--- @param callback fun(event: ServerEntityEffectUpdateEvent)
--- @return boolean
function unregisterEntityEffectUpdate(callback) end

registerEntityEffectUpdateCallback = registerEntityEffectUpdate
unregisterEntityEffectUpdateCallback = unregisterEntityEffectUpdate

--- @class ServerSignUpdateEvent
--- @field player entity
--- @field world serverworld
--- @field id integer Prompt ID returned by openSign.
--- @field tag? any Value supplied to openSign.
--- @field lines string[] All four submitted lines, indexed from 1 to 4.

---Receive a sign submitted to this script. Read the first line with tonumber(event.lines[1]).
--- @param callback fun(event: ServerSignUpdateEvent)
--- @return boolean
function registerSignUpdate(callback) end

---Remove a previously registered SignUpdate handler.
--- @param callback fun(event: ServerSignUpdateEvent)
--- @return boolean
function unregisterSignUpdate(callback) end

registerSignUpdateCallback = registerSignUpdate
unregisterSignUpdateCallback = unregisterSignUpdate
registerSignSubmit = registerSignUpdate
unregisterSignSubmit = unregisterSignUpdate

--- @class ServerInventoryEvent
--- @field player entity
--- @field world serverworld
--- @field containerId integer
--- @field container? LuaContainer Compare this handle with the window you opened.
--- @field action string

--- @class ServerSlotClickEvent : ServerInventoryEvent
--- @field slot integer Zero-based slot or -999 outside the window.
--- @field button integer
--- @field clickType integer
--- @field item? item Stack in the clicked slot.
--- @field carried? item Cursor stack.

---Check a click before the move or drop stage. Return false to cancel.
--- @param callback fun(event: ServerSlotClickEvent): boolean?
--- @return boolean
function registerSlotClick(callback) end

---Remove a previously registered SlotClick handler.
--- @param callback fun(event: ServerSlotClickEvent): boolean?
--- @return boolean
function unregisterSlotClick(callback) end

registerSlotClickCallback = registerSlotClick
unregisterSlotClickCallback = unregisterSlotClick

--- @class ServerItemMoveEvent : ServerInventoryEvent
--- @field fromSlot integer -1 for cursor, -2 for automatic selection.
--- @field toSlot integer -1 for cursor, -2 for automatic selection.
--- @field button integer
--- @field item? item
--- @field target? item

---Check a requested transfer. Return false to cancel.
--- @param callback fun(event: ServerItemMoveEvent): boolean?
--- @return boolean
function registerItemMove(callback) end

---Remove a previously registered ItemMove handler.
--- @param callback fun(event: ServerItemMoveEvent): boolean?
--- @return boolean
function unregisterItemMove(callback) end

registerItemMoveCallback = registerItemMove
unregisterItemMoveCallback = unregisterItemMove

--- @class ServerItemDropEvent : ServerInventoryEvent
--- @field slot integer
--- @field count integer
--- @field wholeStack boolean
--- @field item item

---Check a requested drop. Return false to cancel.
--- @param callback fun(event: ServerItemDropEvent): boolean?
--- @return boolean
function registerItemDrop(callback) end

---Remove a previously registered ItemDrop handler.
--- @param callback fun(event: ServerItemDropEvent): boolean?
--- @return boolean
function unregisterItemDrop(callback) end

registerItemDropCallback = registerItemDrop
unregisterItemDropCallback = unregisterItemDrop

--- @class ServerAnvilEvent : ServerInventoryEvent
--- @field name string Current or proposed text.
--- @field item? item Left input.
--- @field material? item Right input.

--- @class ServerAnvilRenameEvent : ServerAnvilEvent
--- @field previousName string Last accepted text.

---Check a proposed name on each edit. Use registerAnvilResult for confirmation. Return false to cancel.
--- @param callback fun(event: ServerAnvilRenameEvent): boolean?
--- @return boolean
function registerAnvilRename(callback) end

---Remove a previously registered AnvilRename handler.
--- @param callback fun(event: ServerAnvilRenameEvent): boolean?
--- @return boolean
function unregisterAnvilRename(callback) end

registerAnvilRenameCallback = registerAnvilRename
unregisterAnvilRenameCallback = unregisterAnvilRename

--- @class ServerAnvilResultEvent : ServerAnvilEvent
--- @field slot integer Output slot 2.
--- @field button integer
--- @field result item
--- @field cost integer Level cost.

---Check an attempt to take the result before the enchantment check. Return false to cancel.
--- @param callback fun(event: ServerAnvilResultEvent): boolean?
--- @return boolean
function registerAnvilResult(callback) end

---Remove a previously registered AnvilResult handler.
--- @param callback fun(event: ServerAnvilResultEvent): boolean?
--- @return boolean
function unregisterAnvilResult(callback) end

registerAnvilResultCallback = registerAnvilResult
unregisterAnvilResultCallback = unregisterAnvilResult

--- @class ServerAnvilEnchantEvent : ServerAnvilResultEvent
--- @field book item
--- @field enchantments table<string, integer> Result levels by enchantment ID.
--- @field changes table<string, integer> Added or upgraded levels.

---Check a book upgrade before consuming inputs and levels. Return false to cancel.
--- @param callback fun(event: ServerAnvilEnchantEvent): boolean?
--- @return boolean
function registerAnvilEnchant(callback) end

---Remove a previously registered AnvilEnchant handler.
--- @param callback fun(event: ServerAnvilEnchantEvent): boolean?
--- @return boolean
function unregisterAnvilEnchant(callback) end

registerAnvilEnchantCallback = registerAnvilEnchant
unregisterAnvilEnchantCallback = unregisterAnvilEnchant

--- @class ServerPlayerJoinEvent
--- @field player entity
--- @field world serverworld
--- @field name string
--- @field uuid string

---Observe a new player connection.
--- @param callback fun(event: ServerPlayerJoinEvent)
--- @return boolean
function registerPlayerJoin(callback) end

---Remove a previously registered PlayerJoin handler.
--- @param callback fun(event: ServerPlayerJoinEvent)
--- @return boolean
function unregisterPlayerJoin(callback) end

registerPlayerJoinCallback = registerPlayerJoin
unregisterPlayerJoinCallback = unregisterPlayerJoin

--- @class ServerPlayerLeaveEvent
--- @field player entity
--- @field world serverworld
--- @field name string
--- @field uuid string

---Observe a disconnect, including a kick.
--- @param callback fun(event: ServerPlayerLeaveEvent)
--- @return boolean
function registerPlayerLeave(callback) end

---Remove a previously registered PlayerLeave handler.
--- @param callback fun(event: ServerPlayerLeaveEvent)
--- @return boolean
function unregisterPlayerLeave(callback) end

registerPlayerLeaveCallback = registerPlayerLeave
unregisterPlayerLeaveCallback = unregisterPlayerLeave
registerPlayerQuit = registerPlayerLeave
unregisterPlayerQuit = unregisterPlayerLeave
registerPlayerQuitCallback = registerPlayerLeave
unregisterPlayerQuitCallback = unregisterPlayerLeave

--- @class ServerResourcePackStatusEvent
--- @field player entity
--- @field world serverworld
--- @field id string Pack UUID.
--- @field status 'ACCEPTED'|'DOWNLOADED'|'SUCCESSFULLY_LOADED'|'DECLINED'|'INVALID_URL'|'FAILED_DOWNLOAD'|'FAILED_RELOAD'|'DISCARDED'
--- @field terminal boolean True for a final response.

---Observe client responses to resource packs requested by this script.
--- @param callback fun(event: ServerResourcePackStatusEvent)
--- @return boolean
function registerResourcePackStatus(callback) end

---Remove a previously registered ResourcePackStatus handler.
--- @param callback fun(event: ServerResourcePackStatusEvent)
--- @return boolean
function unregisterResourcePackStatus(callback) end

registerResourcePackStatusCallback = registerResourcePackStatus
unregisterResourcePackStatusCallback = unregisterResourcePackStatus

--- @class ClientScriptStatusEvent
--- @field player entity
--- @field id string Request ID shared by all entries in the batch.
--- @field status "accepted"|"declined"|"unavailable"|"timeout"|"busy"|"error"|"disconnected"

--- Reports a single final status per client script request.
--- @param callback fun(event: ClientScriptStatusEvent)
--- @return boolean
function registerClientScriptStatus(callback) end

--- @param callback fun(event: ClientScriptStatusEvent)
--- @return boolean
function unregisterClientScriptStatus(callback) end

onClientScriptStatus = registerClientScriptStatus
registerClientScriptStatusCallback = registerClientScriptStatus
unregisterClientScriptStatusCallback = unregisterClientScriptStatus


--- @class ServerCommandContext
--- @field sender string
--- @field player? entity Nil for console commands.
--- @field rawArgs string Unsplit arguments.
--- @field reply fun(text: string)

--- @class ServerCommandInput
--- @field player? entity
--- @field sender string
--- @field args string[] Completed words.
--- @field argIndex integer One-based index.
--- @field currentArg string
--- @field input string Same as currentArg.
--- @field fullInput string

--- @alias ServerSuggestion string|{text: string, tooltip?: string}
--- @alias ServerSuggestions fun(info: ServerCommandInput): string|ServerSuggestion[]

---Register a command on the server thread. Unloading the script removes its commands.
--- @param name string Lowercase name without a slash.
--- @param callback fun(name: string, args: string[], sender: string, ctx: ServerCommandContext): boolean|integer|nil
--- @param suggestions? ServerSuggestions
--- @param adminOnly? boolean Require COMMANDS_ADMIN for execution and completion. Defaults to false.
--- @return boolean success False for an invalid or occupied name.
function registerCommand(name, callback, suggestions, adminOnly) end

---Remove a command owned by this script.
--- @param name string
--- @return boolean
function unregisterCommand(name) end

--- @class ServerDamageEvent
--- @field entity entity Victim.
--- @field player? entity Present for player victims.
--- @field attacker? entity Causing entity.
--- @field direct? entity Direct source, e.g. an arrow.
--- @field source string Damage source ID.
--- @field damage number Incoming damage before mitigation.

--- @param callback fun(event: ServerDamageEvent): boolean|number|table|nil
--- @return boolean
function registerEntityDamage(callback) end
--- @param callback function
--- @return boolean
function unregisterEntityDamage(callback) end
onEntityDamage = registerEntityDamage
registerEntityDamageCallback = registerEntityDamage
unregisterEntityDamageCallback = unregisterEntityDamage

--- @param callback fun(event: ServerDamageEvent): boolean|number|table|nil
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
function registerPlayerDeath(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerDeath(callback) end
onPlayerDeath = registerPlayerDeath
registerPlayerDeathCallback = registerPlayerDeath
unregisterPlayerDeathCallback = unregisterPlayerDeath

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerKill(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerKill(callback) end
onPlayerKill = registerPlayerKill
registerPlayerKillCallback = registerPlayerKill
unregisterPlayerKillCallback = unregisterPlayerKill

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerRespawn(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerRespawn(callback) end
onPlayerRespawn = registerPlayerRespawn
registerPlayerRespawnCallback = registerPlayerRespawn
unregisterPlayerRespawnCallback = unregisterPlayerRespawn

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerJump(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerJump(callback) end
onPlayerJump = registerPlayerJump
registerPlayerJumpCallback = registerPlayerJump
unregisterPlayerJumpCallback = unregisterPlayerJump

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerGameModeChange(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerGameModeChange(callback) end
onPlayerGameModeChange = registerPlayerGameModeChange
registerPlayerGameModeChangeCallback = registerPlayerGameModeChange
unregisterPlayerGameModeChangeCallback = unregisterPlayerGameModeChange

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerTeleport(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerTeleport(callback) end
onPlayerTeleport = registerPlayerTeleport
registerPlayerTeleportCallback = registerPlayerTeleport
unregisterPlayerTeleportCallback = unregisterPlayerTeleport

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerChangeWorld(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerChangeWorld(callback) end
onPlayerChangeWorld = registerPlayerChangeWorld
registerPlayerChangeWorldCallback = registerPlayerChangeWorld
unregisterPlayerChangeWorldCallback = unregisterPlayerChangeWorld

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerPickupItem(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerPickupItem(callback) end
onPlayerPickupItem = registerPlayerPickupItem
registerPlayerPickupItemCallback = registerPlayerPickupItem
unregisterPlayerPickupItemCallback = unregisterPlayerPickupItem

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerConsumeItem(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerConsumeItem(callback) end
onPlayerConsumeItem = registerPlayerConsumeItem
registerPlayerConsumeItemCallback = registerPlayerConsumeItem
unregisterPlayerConsumeItemCallback = unregisterPlayerConsumeItem

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerHungerChange(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerHungerChange(callback) end
onPlayerHungerChange = registerPlayerHungerChange
registerPlayerHungerChangeCallback = registerPlayerHungerChange
unregisterPlayerHungerChangeCallback = unregisterPlayerHungerChange

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerSneak(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerSneak(callback) end
onPlayerSneak = registerPlayerSneak
registerPlayerSneakCallback = registerPlayerSneak
unregisterPlayerSneakCallback = unregisterPlayerSneak

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerPlayerSprint(callback) end
--- @param callback function
--- @return boolean
function unregisterPlayerSprint(callback) end
onPlayerSprint = registerPlayerSprint
registerPlayerSprintCallback = registerPlayerSprint
unregisterPlayerSprintCallback = unregisterPlayerSprint

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerEntityDeath(callback) end
--- @param callback function
--- @return boolean
function unregisterEntityDeath(callback) end
onEntityDeath = registerEntityDeath
registerEntityDeathCallback = registerEntityDeath
unregisterEntityDeathCallback = unregisterEntityDeath

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerEntitySpawn(callback) end
--- @param callback function
--- @return boolean
function unregisterEntitySpawn(callback) end
onEntitySpawn = registerEntitySpawn
registerEntitySpawnCallback = registerEntitySpawn
unregisterEntitySpawnCallback = unregisterEntitySpawn

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerProjectileHit(callback) end
--- @param callback function
--- @return boolean
function unregisterProjectileHit(callback) end
onProjectileHit = registerProjectileHit
registerProjectileHitCallback = registerProjectileHit
unregisterProjectileHitCallback = unregisterProjectileHit

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerBlockPlace(callback) end
--- @param callback function
--- @return boolean
function unregisterBlockPlace(callback) end
onBlockPlace = registerBlockPlace
registerBlockPlaceCallback = registerBlockPlace
unregisterBlockPlaceCallback = unregisterBlockPlace

--- @param callback fun(event: table): boolean|string|table|nil
--- @return boolean
function registerExplosion(callback) end
--- @param callback function
--- @return boolean
function unregisterExplosion(callback) end
onExplosion = registerExplosion
registerExplosionCallback = registerExplosion
unregisterExplosionCallback = unregisterExplosion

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
