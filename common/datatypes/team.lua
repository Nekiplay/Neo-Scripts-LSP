--- @meta

---A scoreboard team. Changes on the server are shared with clients.
--- @class team
--- @field name string Registered name.
--- @field exists boolean False after removal.
--- @field displayName string
--- @field display_name string
--- @field prefix string
--- @field suffix string
--- @field color? string Minecraft color name. Set nil to reset.
--- @field friendlyFire boolean
--- @field friendly_fire boolean
--- @field seeFriendlyInvisibles boolean
--- @field see_friendly_invisibles boolean
--- @field nameTagVisibility string
--- @field name_tag_visibility string
--- @field deathMessageVisibility string
--- @field death_message_visibility string
--- @field collisionRule string
--- @field collision_rule string
--- @field members string[] Sorted score holder names.
--- @field players string[] Alias of members.
--- @field size integer
local team = {}

---Move a score holder to this team.
--- @overload fun(holder: entity|string): boolean
--- @param holder entity|string
--- @return boolean
function team:addPlayer(holder) end

team.add_player = team.addPlayer
team.addMember = team.addPlayer

---Remove a member from this team.
--- @overload fun(holder: entity|string): boolean
--- @param holder entity|string
--- @return boolean
function team:removePlayer(holder) end

team.remove_player = team.removePlayer
team.removeMember = team.removePlayer

---Check membership by entity or score holder name.
--- @overload fun(holder: entity|string): boolean
--- @param holder entity|string
--- @return boolean
function team:hasPlayer(holder) end

team.has_player = team.hasPlayer
team.hasMember = team.hasPlayer

---Set the sidebar shared by teams of this color. Pass nil to clear it. Requires a team color.
--- @overload fun(target: objective|string|nil): boolean
--- @param target objective|string|nil
--- @return boolean
function team:setSidebar(target) end

team.set_sidebar = team.setSidebar

---Remove all members and keep the team.
--- @overload fun(): boolean
--- @return boolean
function team:clear() end

---Delete this team.
--- @overload fun(): boolean
--- @return boolean
function team:remove() end

return team
