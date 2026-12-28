---@meta

---Server module. Provides access to the Minecraft server, its levels and online players.
---Usage: local server = require("server")
---@class server
--- @field scoreboard scoreboard? Shared server scoreboard.
--- @field luckPerms luckperms Optional LuckPerms integration.
--- @field luckperms luckperms Alias for luckPerms.
local server = {}

---Absolute, normalized path to the world save folder shared by all dimensions.
--- @return string? path
function server.getWorldFolder() end

---Original world root path as supplied by Minecraft.
--- @return string
function server.getRootLevelPath() end

---Returns the world (level) by dimension identifier.
--- @param name? string Dimension identifier like "minecraft:overworld" (default "minecraft:overworld")
--- @return serverworld?
function server.getLevel(name) end

---Alias for getLevel
--- @param name? string Dimension identifier like "minecraft:overworld"
--- @return serverworld?
function server.getWorld(name) end

---Returns a list of all loaded worlds (dimensions).
--- @return serverworld[]
function server.getLevels() end

---Alias for getLevels
--- @return serverworld[]
function server.getWorlds() end

---Returns a list of all online players.
--- @return entity[]
function server.getOnlinePlayers() end

---Finds an online player by name (case-insensitive) or UUID.
--- @param name_or_uuid string Player name or UUID string
--- @return entity?
function server.getPlayer(name_or_uuid) end

--- @class ClientScriptFile
--- @field file string Relative Lua path under server-modules, or a virtual path when lines is supplied.
--- @field common? boolean For script entries only. Defines runtime items and blocks on both peers.
--- @field lines? string|string[] UTF-8 Lua text or lines joined with a newline. Omit to read the server file.

--- @class ClientScriptInline
--- @field file? string Virtual .lua path, defaults to entry_<index>.lua.
--- @field common? boolean Run restricted content.registerItem and content.registerBlock declarations on server and client before client entries.
--- @field lines string|string[] Lua text or lines joined with a newline.

--- @alias ClientScriptEntry string|ClientScriptFile|ClientScriptInline
--- @alias ClientScriptAsset string|ClientScriptFile

--- Check the current Neo Scripts Lua channel. May be false during join negotiation.
--- @param player entity|string Player, name or UUID.
--- @return boolean available False for offline or unsupported clients.
function server.hasNeoScripts(player) end

--- Queue one request for an online player. A string is one source, an array starts entries in order.
--- @param player entity|string Player, name or UUID.
--- @param name string Request name, 1-48 ASCII letters, digits, dots, underscores or hyphens.
--- @param source string|ClientScriptEntry[] Up to 32 entries. Each source allows 30000 UTF-8 bytes.
--- @param assets? ClientScriptAsset[] Extra Lua modules, images, fonts or shaders. Up to 512 files including batch entries.
--- @return string? request_id Nil if unavailable or another request is pending.
function server.requestClientScript(player, name, source, assets) end

--- One approval and one ClientScriptStatus for the entire batch. Each string entry is Lua code.
--- Common item models are checked before accepted. Missing models return error.
--- require checks the caller's folder, then the batch root, then allowed built-ins.
--- @param player entity|string
--- @param name string
--- @param scripts ClientScriptEntry[] Ordered array of 1-32 scripts.
--- @param files? ClientScriptAsset[] Filenames under config/neoscripts/server-modules or inline Lua modules.
--- @return string? request_id
function server.requestClientScripts(player, name, scripts, files) end

---Broadcasts a message to all players (string or text component).
--- @param message string Message text or text component
--- @return boolean success
function server.broadcast(message) end

---Executes a command as the console with full permissions, output suppressed.
---Optional position sets the anchor point for relative coordinates (~).
--- @param command string Command string with or without leading "/"
--- @param x number? Position x for relative coordinates
--- @param y number? Position y
--- @param z number? Position z
--- @return boolean|entity|entity[] result TRUE if no entities spawned, spawned entity/entities otherwise, false on error
--- @return number? value Numeric command result or nil
--- @return string? error Error message or nil
function server.executeCommand(command, x, y, z) end

---Alias for executeCommand
--- @param command string Command string with or without leading "/"
--- @param x number? Position x for relative coordinates
--- @param y number? Position y
--- @param z number? Position z
--- @return boolean|entity|entity[] result
--- @return number? value
--- @return string? error
function server.runCommand(command, x, y, z) end

---Calls the function after the given amount of ticks (1 tick = 50 ms). The callback runs on the main server thread.
--- @param ticks integer Delay in ticks
--- @param fn fun() Callback function
--- @return boolean success
function server.schedule(ticks, fn) end

---Runs the function on the main server thread (useful from other threads).
--- @param fn fun() Callback function
--- @return boolean success
function server.runTask(fn) end

---Returns current server TPS (max 20).
--- @return number tps
function server.getTps() end

---Alias for getTps
--- @return number tps
function server.getTPS() end

---Returns average tick time in milliseconds.
--- @return number mspt
function server.getMspt() end

---Alias for getMspt
--- @return number mspt
function server.getMSPT() end

---Reads a gamerule value.
--- @param name string Gamerule name like "keepInventory"
--- @return boolean|number|string value Current value
function server.gameRule(name) end

---Sets a gamerule value.
--- @param name string Gamerule name like "keepInventory"
--- @param value boolean|number|string New value
--- @return string value String representation of the new value
--- @overload fun(name: string): boolean|number|string
function server.gameRule(name, value) end

---Aliases for gameRule
--- @param name string Gamerule name
--- @param value boolean|number|string? New value (omit to read)
--- @return boolean|number|string value
function server.gamerule(name, value) end

---Alias for gameRule
--- @param name string Gamerule name
--- @param value boolean|number|string? New value (omit to read)
--- @return boolean|number|string value
function server.getGameRule(name, value) end

---Alias for gameRule
--- @param name string Gamerule name
--- @param value boolean|number|string? New value (omit to read)
--- @return boolean|number|string value
function server.setGameRule(name, value) end

---Reads the world difficulty: "peaceful", "easy", "normal" or "hard".
--- @return string difficulty
function server.difficulty() end

---Sets the world difficulty by name or id (0-3).
--- @param value string|integer Difficulty ("peaceful", "easy", "normal", "hard" or 0-3)
--- @return string difficulty New difficulty name
--- @overload fun(): string
function server.difficulty(value) end

---Aliases for difficulty
--- @param value string|integer? Difficulty (omit to read)
--- @return string difficulty
function server.getDifficulty(value) end

---Alias for difficulty
--- @param value string|integer? Difficulty (omit to read)
--- @return string difficulty
function server.setDifficulty(value) end

---Saves all worlds and player data.
--- @return boolean success
function server.saveAll() end

---Stops the server (saves everything first).
function server.stop() end

---Open a private menu on the server thread. Handle clicks with registerSlotClick.
--- @overload fun(player: entity|string, type: MenuType, title?: string, rows?: integer): LuaContainer?
--- @param player entity|string Online player or name.
--- @param options MenuOptions
--- @return LuaContainer? menu Nil if the screen cannot open.
function server.openContainer(player, options) end

---Open a private menu on the server thread. Handle clicks with registerSlotClick.
--- @overload fun(player: entity|string, type: MenuType, title?: string, rows?: integer): LuaContainer?
--- @param player entity|string Online player or name.
--- @param options MenuOptions
--- @return LuaContainer? menu Nil if the screen cannot open.
function server.openMenu(player, options) end

---Return the active Lua menu, or nil for ordinary screens.
--- @param player entity|string Online player or name.
--- @return LuaContainer?
function server.getOpenContainer(player) end

---Open a temporary sign editor for one player. Match registerSignUpdate by prompt ID.
--- @param player entity|string Online player or name.
--- @param lines? string[] Up to four initial lines, indexed from 1.
--- @param tag? any Passed back as event.tag.
--- @return integer? id Nil if opening failed.
function server.openSign(player, lines, tag) end

---Open a temporary sign editor for one player. Match registerSignUpdate by prompt ID.
--- @param player entity|string Online player or name.
--- @param lines? string[] Up to four initial lines, indexed from 1.
--- @param tag? any Passed back as event.tag.
--- @return integer? id Nil if opening failed.
function server.openSignEditor(player, lines, tag) end

---Access the shared scoreboard on the server thread.
--- @return scoreboard?
function server.getScoreboard() end

---Submit a command with the player's identity and permissions. Success means submitted.
--- @param player entity|string Online player or name.
--- @param command string Leading slash optional.
--- @return boolean
function server.executePlayerCommand(player, command) end

---Submit a command with the player's identity and permissions. Success means submitted.
--- @param player entity|string Online player or name.
--- @param command string Leading slash optional.
--- @return boolean
function server.executeCommandAsPlayer(player, command) end

--- @class ResourcePackOptions
--- @field sha1? string Optional 40-digit hexadecimal SHA-1.
--- @field prompt? string Message shown to the player.
--- @field required? boolean Defaults to false.

---Request a pack for one connection. Track the returned UUID with registerResourcePackStatus.
--- @param player entity|string Online player or name.
--- @param url string HTTP or HTTPS download URL.
--- @param options? ResourcePackOptions|string Settings or SHA-1 string.
--- @return string? id
function server.sendResourcePack(player, url, options) end

---Request a pack for one connection. Track the returned UUID with registerResourcePackStatus.
--- @param player entity|string Online player or name.
--- @param url string HTTP or HTTPS download URL.
--- @param options? ResourcePackOptions|string Settings or SHA-1 string.
--- @return string? id
function server.pushResourcePack(player, url, options) end

---Remove a pack from this connection, including packs sent by another script.
--- @param player entity|string Online player or name.
--- @param id string Pack UUID.
--- @return boolean
function server.removeResourcePack(player, id) end

---Remove a pack from this connection, including packs sent by another script.
--- @param player entity|string Online player or name.
--- @param id string Pack UUID.
--- @return boolean
function server.popResourcePack(player, id) end

---Disconnect an online player.
--- @param target entity|string Player, name or UUID.
--- @param reason? string
--- @return boolean
function server.kickPlayer(target, reason) end

---Disconnect an online player.
--- @param target entity|string Player, name or UUID.
--- @param reason? string
--- @return boolean
function server.kick(target, reason) end

---Grant operator privileges.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.opPlayer(target) end

---Grant operator privileges.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.op(target) end

---Revoke operator privileges.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.deopPlayer(target) end

---Revoke operator privileges.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.deop(target) end

---Ban a profile and disconnect it if online.
--- @param target entity|string Player, name or UUID.
--- @param reason? string
--- @param seconds? integer Positive duration in seconds. Omit for a permanent ban.
--- @return boolean
function server.banPlayer(target, reason, seconds) end

---Ban a profile and disconnect it if online.
--- @param target entity|string Player, name or UUID.
--- @param reason? string
--- @param seconds? integer Positive duration in seconds. Omit for a permanent ban.
--- @return boolean
function server.ban(target, reason, seconds) end

---Remove a profile ban.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.unbanPlayer(target) end

---Remove a profile ban.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.unban(target) end

---Check operator status.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.isOp(target) end

---Check for an active profile ban.
--- @param target entity|string Player, name or UUID.
--- @return boolean
function server.isBanned(target) end

--- Open a read-only book for one online player.
--- @param player entity|string
--- @param book LuaBookOptions|item|string|table
--- @return boolean?
function server.openBook(player, book) end

--- Read a book, defaulting to the player's main hand.
--- @param player entity|string
--- @param book? item
--- @return LuaBookEvent?
function server.readBook(player, book) end

--- Open an editor directly on supported clients. Vanilla players use the temporary book in a free hotbar slot. Listen with registerBookUpdate.
--- @param player entity|string
--- @param pages? string[]
--- @param tag? any
--- @param forceVanilla? boolean Use the hotbar even when Neo-Scripts is available.
--- @return integer? id Nil when no free hotbar slot is available.
function server.openBookEditor(player, pages, tag, forceVanilla) end

--- @param options table
--- @return table
function server.createBossBar(options) end

--- @param delay integer
--- @param callback function
--- @return table
function server.runLater(delay, callback) end

--- @param delay integer
--- @param period integer
--- @param callback function
--- @return table
function server.runRepeating(delay, period, callback) end

--- @param callback function
--- @return boolean
function server.runSync(callback) end

--- @param callback function
--- @return table
function server.runAsync(callback) end

--- @param uuid string
--- @return table?
function server.getOfflinePlayer(uuid) end

--- @param title string|LuaComponent|LuaComponentBuilder
--- @param subtitle? string|LuaComponent|LuaComponentBuilder
--- @return boolean
function server.broadcastTitle(title, subtitle) end

--- @param text string|LuaComponent|LuaComponentBuilder
--- @return boolean
function server.broadcastActionBar(text) end

return server
