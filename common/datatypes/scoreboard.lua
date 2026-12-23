--- @meta

---Single scoreboard objective object. Returned by scoreboard:get_objective, scoreboard:create_objective, scoreboard.objectives and scoreboard:get_display.
---Client changes are local; server changes are synced to clients automatically.
--- @class objective
--- @field displayName string Writable title.
--- @field renderType 'integer'|'hearts'
--- @field hideNumbers boolean Hide numeric values in the sidebar.
--- @field hide_numbers boolean Alias of hideNumbers.
--- @field name string Objective name
--- @field display_name string Display text (writable via string or component)
--- @field criteria string Criteria name (read only), e.g. "dummy"
--- @field render_type string Render type (writable): "integer" or "hearts"
local objective = {}

--- Reads a score without creating it
--- @param holder entity|string Entity or score holder name (player or fake player)
--- @return number? value Current value, nil if there is no score
function objective.get_score(holder) end
objective.getScore = objective.get_score

--- Sets a score, creates it if missing
--- @param holder entity|string Entity or score holder name
--- @param value integer New value
--- @return boolean success
function objective.set_score(holder, value) end
objective.setScore = objective.set_score

--- Adds a delta to a score, creates it if missing
--- @param holder entity|string Entity or score holder name
--- @param delta integer Amount to add (can be negative)
--- @return boolean success
function objective.add_score(holder, delta) end
objective.addScore = objective.add_score

--- Increments a score by 1 and returns the new value
--- @param holder entity|string Entity or score holder name
--- @return integer? value New value
function objective.increment_score(holder) end
objective.incrementScore = objective.increment_score

--- Resets (deletes) a single score
--- @param holder entity|string Entity or score holder name
--- @return boolean success
function objective.reset_score(holder) end
objective.resetScore = objective.reset_score

--- Alias for reset_score
--- @param holder entity|string Entity or score holder name
--- @return boolean success
function objective.remove_score(holder) end
objective.removeScore = objective.remove_score

--- Lists all scores of this objective
--- @return {owner: string, value: integer, display: string?}[] scores
function objective.list_scores() end
objective.listScores = objective.list_scores

---Give a stable score holder a display label and sort value.
--- @param holder entity|string
--- @param text string
--- @param score integer
--- @return boolean
function objective.setLine(holder, text, score) end

---Delete all scores while keeping the objective.
--- @return boolean
function objective.clear() end

objective.set_line = objective.setLine

---Access the shared board with server.getScoreboard() or require("scoreboard") on the server.
---Use player.getScoreboard() for the local client board.
---Client changes are local; server changes are synced to clients automatically.
--- @class scoreboard
--- @field teams team[] Registered teams.
--- @field displaySlots string[] Alias of display_slots.
--- @field objectives objective[] All objectives
--- @field display_slots string[] Available display slot names: "list", "sidebar", "below_name", "sidebar.team.gold", ...
local scoreboard = {}

--- Returns an objective by name
--- @param name objective|string Objective or name
--- @return objective?
function scoreboard.get_objective(name) end

--- Alias for get_objective
--- @param name objective|string Objective or name
--- @return objective?
function scoreboard.getObjective(name) end

--- Creates a new objective
--- @param name string Objective name
--- @param criteria string? Criteria name, default "dummy" ("dummy", "trigger", "health", "deathCount", ...)
--- @param display_name string? Display name, defaults to the objective name
--- @param render_type string? Render type: "integer" (default) or "hearts"
--- @return objective|false result Created objective, or false if it already exists
function scoreboard.create_objective(name, criteria, display_name, render_type) end
scoreboard.createObjective = scoreboard.create_objective

--- Alias for create_objective
--- @param name string Objective name
--- @param criteria string? Criteria name, default "dummy"
--- @param display_name string? Display name, defaults to the objective name
--- @param render_type string? Render type: "integer" (default) or "hearts"
--- @return objective|false result Created objective, or false if it already exists
function scoreboard.add_objective(name, criteria, display_name, render_type) end
scoreboard.addObjective = scoreboard.add_objective

--- Removes an objective with all its scores
--- @param name objective|string Objective or name
--- @return boolean success
function scoreboard.remove_objective(name) end
scoreboard.removeObjective = scoreboard.remove_objective

--- Alias for remove_objective
--- @param name objective|string Objective or name
--- @return boolean success
function scoreboard.delete_objective(name) end
scoreboard.deleteObjective = scoreboard.delete_objective

--- Reads a score without creating it
--- @param objective_name objective|string Objective or name
--- @param holder entity|string Entity or score holder name
--- @return number? value Current value, nil if there is no score
function scoreboard.get_score(objective_name, holder) end
scoreboard.getScore = scoreboard.get_score

--- Sets a score, creates it if missing
--- @param objective_name objective|string Objective or name
--- @param holder entity|string Entity or score holder name
--- @param value integer New value
--- @return boolean success
function scoreboard.set_score(objective_name, holder, value) end
scoreboard.setScore = scoreboard.set_score

--- Adds a delta to a score, creates it if missing
--- @param objective_name objective|string Objective or name
--- @param holder entity|string Entity or score holder name
--- @param delta integer Amount to add (can be negative)
--- @return boolean success
function scoreboard.add_score(objective_name, holder, delta) end
scoreboard.addScore = scoreboard.add_score

--- Resets (deletes) a single score
--- @param objective_name objective|string Objective or name
--- @param holder entity|string Entity or score holder name
--- @return boolean success
function scoreboard.reset_score(objective_name, holder) end
scoreboard.resetScore = scoreboard.reset_score

--- Alias for reset_score
--- @param objective_name objective|string Objective or name
--- @param holder entity|string Entity or score holder name
--- @return boolean success
function scoreboard.remove_score(objective_name, holder) end
scoreboard.removeScore = scoreboard.remove_score

--- Lists all scores of an objective
--- @param objective_name objective|string Objective or name
--- @return {owner: string, value: integer, display: string?}[] scores
function scoreboard.list_scores(objective_name) end
scoreboard.listScores = scoreboard.list_scores

--- Returns the objective shown in a display slot
--- @param slot string|integer Slot name (see display_slots) or slot id
--- @return objective?
function scoreboard.get_display(slot) end
scoreboard.getDisplay = scoreboard.get_display

--- Shows an objective in a display slot, nil clears the slot
--- @param slot string|integer Slot name (see display_slots) or slot id
--- @param objective_name objective|string|nil Objective name or nil to clear
--- @return boolean success
function scoreboard.set_display(slot, objective_name) end
scoreboard.setDisplay = scoreboard.set_display

---Look up a team on this board.
--- @param name string|team
--- @return team?
function scoreboard.getTeam(name) end

scoreboard.get_team = scoreboard.getTeam

---Create a team. Blank or occupied names return nil.
--- @param name string
--- @param displayName? string
--- @return team?
function scoreboard.createTeam(name, displayName) end

scoreboard.create_team = scoreboard.createTeam
scoreboard.addTeam = scoreboard.createTeam

---Find the team for a score holder.
--- @param holder entity|string
--- @return team?
function scoreboard.getPlayerTeam(holder) end

scoreboard.get_player_team = scoreboard.getPlayerTeam

---Delete the team and its memberships.
--- @param target team|string
--- @return boolean
function scoreboard.removeTeam(target) end

scoreboard.remove_team = scoreboard.removeTeam

---Move a score holder to this team.
--- @param holder entity|string
--- @param target team|string
--- @return boolean
function scoreboard.addPlayerToTeam(holder, target) end

scoreboard.add_player_to_team = scoreboard.addPlayerToTeam

---Leave the current team.
--- @param holder entity|string
--- @return boolean
function scoreboard.removePlayerFromTeam(holder) end

scoreboard.remove_player_from_team = scoreboard.removePlayerFromTeam

return scoreboard
