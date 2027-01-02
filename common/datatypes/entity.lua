--- @meta

--- @class effect
--- @field name string Localized display name.
--- @field category "BENEFICIAL"|"HARMFUL"|"NEUTRAL"
--- @field showIcon boolean Whether the effect requests a HUD icon.
--- @field infinite boolean
--- @field ambient boolean
--- @field type string
--- @field duration number
--- @field amplifier number

--- @class LuaComponent

--- @class LuaComponentBuilder

--- @class entity
--- @field id string Entity id
--- @field uuid string Entity uuid
--- @field name string Entity name
--- @field identifier string Block translation id like "minecraft:cow"
--- @field display_name string Entity formatted name
--- @field is_alive boolean Check entity health > 0
--- @field is_child boolean Check entity is child
--- @field is_baby boolean Check entity is child
--- @field type string Entity type like "entity.minecraft.cow"
--- @field x number Entity position x
--- @field y number Entity position y
--- @field z number Entity position z
--- @field gravity number Entity gravity
--- @field horizontal_collision boolean Entity is touch horizontal block
--- @field vertical_collision boolean Entity is touch vertical block
--- @field controlled_venicle entity? Entity used boat or minecart
--- @field pos vector3d Entity position
--- @field position vector3d Entity position
--- @field blockpos blockpos Get entity block position
--- @field box box Entity box
--- @field velocity_x number Entity x velocity (writable)
--- @field velocity_y number Entity y velocity (writable)
--- @field velocity_z number Entity z velocity (writable)
--- @field velocity vector3d Entity velocity (writable)
--- @field width number Entity width
--- @field height number Entity height
--- @field yaw number Entity yaw rotation (writable)
--- @field pitch number Entity pitch rotation (writable)
--- @field age number Entity age time
--- @field direction direction Entity current facing direction
--- @field nearest_view_direction direction Closest axis-aligned view direction
--- @field touching_unloaded_chunk boolean Check entity touches an unloaded chunk
--- @field hurt_marked boolean Entity motion resync flag
--- @field custom_name string? Custom name text (writable via string or component, nil removes it)
--- @field custom_name_visible boolean? Always show custom name (writable)
--- @field no_gravity boolean? Disable gravity (writable)
--- @field invulnerable boolean? Invulnerability state (writable)
--- @field glowing boolean? Glowing outline state (writable)
--- @field is_on_ground boolean Check entity is on ground
--- @field is_touching_water boolean Check entity is touching water
--- @field is_in_lava boolean Check entity is touching lava
--- @field is_sneaking boolean Check entity is sneaking
--- @field is_sprinting boolean Check entity is sprinting
--- @field is_swimming boolean Check entity is swimming
--- @field is_crouching boolean Check entity is crouching
--- @field passengers entity[] Riding entities (writable: assign a table of entities to replace all passengers)
--- @field distance_to_player number Distance to local player
--- @field item item? Item for ItemFrames and ItemEntity
--- @field health number? Entity health
--- @field absorption number? Read-only absorption in health points for living entities.
--- @field absorption_hearts number? Current yellow hearts, equal to absorption / 2.
--- @field absorptionHearts number? Alias of absorption_hearts.
--- @field saturation_hearts number? Estimated hearts from fast regeneration at rest with full food. Player only, read-only. Prefer server values.
--- @field saturationHearts number? Alias of saturation_hearts.
--- @field hunger integer? Player food level from 0 to 20. Lowering it also caps saturation.
--- @field saturation number? Player saturation from 0 to hunger. Set hunger first. Use the server for authoritative values.
--- @field max_health number? Entity maximum health
--- @field skin string? Player skin texture
--- @field gamemode string? Player gamemode like "survival" (Player entities only)
--- @field is_blocking boolean? Check entity is blocking with a shield (LivingEntity only)
--- @field main_hand item? Get an item in main hand
--- @field off_hand item? Get an item in off hand
--- @field head item? Get an item in head slot
--- @field chest item? Get an item in chestplate slot
--- @field legs item? Get an item in leggins slot
--- @field feet item? Get an item in feet slot
--- @field active_effects effect[]? Get entity potion effects
--- @field inventory container? Player inventory (Player entities only)
--- @field team team? Current scoreboard team, if any.
--- @field scoreboard scoreboard? Player level scoreboard (Player entities only)
--- @field is_invisible boolean Entity invisibility state (writable)
--- @field invisible boolean Alias for is_invisible (writable)
--- @field small boolean? ArmorStand small model (writable, ArmorStand only)
--- @field marker boolean? ArmorStand marker mode: no hitbox and no interaction (writable, ArmorStand only)
--- @field show_arms boolean? ArmorStand arms visibility (writable, ArmorStand only)
--- @field no_base_plate boolean? ArmorStand base plate visibility (writable, ArmorStand only)
--- @field no_baseplate boolean? Alias for no_base_plate
--- @field head_pose rotation3? ArmorStand head pose rotations in degrees {x,y,z} (writable via table or vector3d, ArmorStand only)
--- @field body_pose rotation3? ArmorStand body pose rotations in degrees (ArmorStand only)
--- @field left_arm_pose rotation3? ArmorStand left arm pose rotations in degrees (ArmorStand only)
--- @field right_arm_pose rotation3? ArmorStand right arm pose rotations in degrees (ArmorStand only)
--- @field left_leg_pose rotation3? ArmorStand left leg pose rotations in degrees (ArmorStand only)
--- @field right_leg_pose rotation3? ArmorStand right leg pose rotations in degrees (ArmorStand only)
--- @field text string? TextDisplay formatted text (writable via string or component, TextDisplay only)
--- @field line_width integer? TextDisplay maximum line width in pixels (writable, TextDisplay only)
--- @field text_opacity integer? TextDisplay text opacity 0-255 (writable, TextDisplay only)
--- @field background_color integer? TextDisplay ARGB background color (writable, TextDisplay only)
--- @field text_shadow boolean? TextDisplay text drop shadow (writable, TextDisplay only)
--- @field has_text_shadow boolean? Alias for text_shadow
--- @field see_through boolean? TextDisplay visible through blocks when true (writable, TextDisplay only)
--- @field use_default_background boolean? Use the default background color instead of background_color (writable, TextDisplay only)
--- @field default_background boolean? Alias for use_default_background
--- @field text_align string? Text alignment: "left", "center" or "right" (writable, TextDisplay only)
--- @field text_alignment string? Alias for text_align
--- @field display_item item? ItemDisplay displayed item stack (writable, ItemDisplay only)
--- @field displayed_item item? Alias for display_item
--- @field interaction_width number? Interaction hitbox width, min 0 (writable, Interaction only)
--- @field interaction_height number? Interaction hitbox height, min 0 (writable, Interaction only)
--- @field response boolean? Interaction signals a successful interaction when true (writable, Interaction only)
--- @field display_block block? BlockDisplay displayed block state (writable, BlockDisplay only)
--- @field displayed_block block? Alias for display_block
--- @field billboard string? Display billboard mode (writable, Display only). Values:
---   - "fixed": no rotation, keeps its original orientation (default)
---   - "vertical": turns left/right to face the player
---   - "horizontal": tilts up/down to face the player
---   - "center": always fully faces the player's view
--- @field billboard_mode string? Alias for billboard
--- @field view_range number? Display visibility distance multiplier, min 0 (writable, Display only)
--- @field shadow_radius number? Display shadow radius, min 0 (writable, Display only)
--- @field shadow_strength number? Display shadow strength 0-1 (writable, Display only)
--- @field brightness_override integer? Display packed light override, -1 disables (writable, Display only)
--- @field transformation transform? Display translation/scale/rotation (writable via transform or raw Transformation userdata, Display only)
--- @field transform transform? Alias for transformation
--- @field nbt string Get entity nbt
local entity = {}

--- Add a potion effect to the entity (LivingEntity only)
--- @param id string Effect identifier like "minecraft:speed", namespace can be omitted
--- @param duration integer? Duration in ticks, -1 for infinite (default -1)
--- @param amplifier integer? Amplifier level (default 0)
--- @return boolean applied
function entity.add_effect(id, duration, amplifier) end

--- Remove a potion effect from the entity, or all effects if id is omitted (LivingEntity only)
--- @param id string? Effect identifier to remove
--- @return boolean success
function entity.remove_effect(id) end

--- Makes the given entity ride on this entity. The passenger automatically dismounts from its current vehicle first.
--- @param passenger entity Entity to seat on this entity
--- @return boolean success
function entity.add_passenger(passenger) end

--- Dismounts the given passenger from this entity.
--- @param passenger entity Must currently be a passenger of this entity
--- @return boolean success False if the entity is not a passenger
function entity.remove_passenger(passenger) end

--- Server players only. Send a private system message to this player's chat.
--- @param text string|LuaComponent|LuaComponentBuilder
function entity.sendMessage(text) end

--- Server player or local client player. Show a message above this player's hotbar.
--- @param text string|LuaComponent|LuaComponentBuilder
function entity.actionBar(text) end

--- Server player or local client player. Show a centered title to this player.
--- @param title string|LuaComponent|LuaComponentBuilder
--- @param subtitle? string|LuaComponent|LuaComponentBuilder Omit to clear the previous subtitle.
function entity.title(title, subtitle) end

--- @return boolean
function entity.clearTitle() end

--- @param fadeIn integer
--- @param stay integer
--- @param fadeOut integer
--- @return boolean
function entity.setTitleTimes(fadeIn, stay, fadeOut) end

--- @param header string|LuaComponent|LuaComponentBuilder
--- @param footer string|LuaComponent|LuaComponentBuilder
--- @return boolean
function entity.setTabHeaderFooter(header, footer) end

--- @param title string|LuaComponent|LuaComponentBuilder
--- @param lines table
--- @return boolean
function entity.setSidebar(title, lines) end

--- @return boolean
function entity.clearSidebar() end

--- @param id string
--- @return boolean
function entity.stopSound(id) end

--- @param pos vector3d|table
--- @return boolean
function entity.setCompassTarget(pos) end

--- @param weather "clear"|"rain"|"thunder" Visual only, for a server player or the local client player.
--- @return boolean
function entity.setWeather(weather) end

--- @param ticks integer
--- @return boolean
function entity.setTime(ticks) end

--- @param id string
--- @param pos vector3d|table
--- @param count? integer
--- @param offset? vector3d|table
--- @param speed? number
--- @return boolean
function entity.sendParticle(id, pos, count, offset, speed) end

--- @return boolean
function entity.closeInventory() end

--- @param item any
--- @return number
function entity.getCooldown(item) end

--- @param item any
--- @return integer
function entity.countItem(item) end

--- @param item any
--- @param amount? number
--- @return boolean
function entity.hasItem(item, amount) end

--- @param radius number
--- @return entity[]
function entity.getNearbyPlayers(radius) end

--- @param distance? number
--- @return vector3d?
function entity.getTargetBlock(distance) end

--- @param distance? number
--- @return entity?
function entity.getTargetEntity(distance) end

--- @return string
function entity.getLocale() end

--- @return integer
function entity.getPing() end

--- Read a signed or writable book, defaulting to the main hand.
--- @param book? item
--- @return LuaBookEvent?
function entity.readBook(book) end

--- Display a written book, a page list or a table with title, author and pages.
--- @param book LuaBookOptions|item|string|table
--- @return boolean
function entity.openBook(book) end

--- @param title string|LuaComponent|LuaComponentBuilder
--- @param description any
--- @param item? any
--- @return boolean
function entity.sendToast(title, description, item) end

---Server players only. Persistent storage shared by scripts using the same player UUID and namespace.
--- @param namespace? string Defaults to "default".
--- @return storage
function entity.getData(namespace) end

--- @return integer
function entity.getPlayTime() end

--- @param id string
--- @return integer
function entity.getStatistic(id) end

--- @param amount? number
--- @return boolean
function entity.heal(amount) end

--- @return boolean
function entity.kill() end

--- @param amount number
--- @param attacker? entity
--- @return boolean
function entity.damage(amount, attacker) end

--- @return boolean
function entity.respawn() end

--- @param pos vector3d|table
--- @return boolean
function entity.setRespawnPoint(pos) end

--- @param world serverworld
--- @param pos vector3d|table
--- @param yaw? number
--- @param pitch? number
--- @return boolean
function entity.teleportTo(world, pos, yaw, pitch) end

--- @param velocity vector3d|table
--- @return boolean
function entity.setVelocity(velocity) end

--- @param enabled boolean
--- @return boolean
function entity.setAllowFlight(enabled) end

--- @param enabled boolean
--- @return boolean
function entity.setFlying(enabled) end

--- @param enabled boolean
--- @return boolean
function entity.setInvulnerable(enabled) end

--- @param enabled boolean
--- @return boolean
function entity.freeze(enabled) end

--- @return boolean
function entity.clearEffects() end

--- @return boolean
function entity.resetFallDistance() end

--- @param target? entity
--- @return boolean
function entity.setSpectatorTarget(target) end

--- @param text string|LuaComponent|LuaComponentBuilder
--- @return boolean
function entity.sendClickableMessage(text) end

--- @param pos vector3d|table
--- @param block string
--- @return boolean
function entity.sendBlockChange(pos, block) end

--- @param pos vector3d|table
--- @return boolean
function entity.resetBlockChange(pos) end

--- @param item any
--- @param amount? number
--- @return boolean
function entity.giveItem(item, amount) end

--- @param item any
--- @param amount? number
--- @return integer
function entity.removeItem(item, amount) end

--- @return boolean
function entity.clearInventory() end

--- @return boolean
function entity.updateInventory() end

--- @param item any
--- @param ticks integer
--- @return boolean
function entity.setCooldown(item, ticks) end

--- @return userdata
function entity.saveState() end

--- @param state userdata
--- @return boolean
function entity.restoreState(state) end

--- @param text? string|LuaComponent|LuaComponentBuilder
--- @return boolean
function entity.setTabName(text) end

--- @param target entity
--- @return boolean
function entity.hideEntity(target) end

--- @param target entity
--- @return boolean
function entity.hidePlayer(target) end

--- @param target entity
--- @return boolean
function entity.showEntity(target) end

--- @param target entity
--- @return boolean
function entity.showPlayer(target) end

--- @param target entity
--- @return boolean
function entity.canSee(target) end

--- @param target entity
--- @param enabled boolean
--- @return boolean
function entity.setGlowingFor(target, enabled) end

--- @param target entity
--- @param text string|LuaComponent|LuaComponentBuilder
--- @return boolean
function entity.setEntityNameFor(target, text) end

--- @class LuaBookEvent
--- @field player entity
--- @field pages string[] One-based plain text pages.
--- @field text string Pages joined by a newline.
--- @field signed boolean
--- @field title string Empty for writable books.
--- @field author string Empty for writable books.
--- @field slot integer Inventory slot, or -1 for a virtual book or a read event.
--- @field id? integer Virtual server prompt ID.
--- @field tag? any Script prompt tag.
--- @class LuaBookOptions
--- @field title? string Up to 32 characters.
--- @field author? string
--- @field pages (string|LuaComponent|LuaComponentBuilder)[]

--- Server scripts can teleport players and other entities within their current world. Client scripts can only move the local player, and the server may correct the position.
--- @param x number
--- @param y number
--- @param z number
--- @param on_ground? boolean Client only, defaults to true
--- @return boolean status
--- @overload fun(pos: vector3d, on_ground?: boolean): boolean
function entity.teleport(x, y, z, on_ground) end

--- @class rotation3
--- @field x number Rotation X in degrees
--- @field y number Rotation Y in degrees
--- @field z number Rotation Z in degrees
