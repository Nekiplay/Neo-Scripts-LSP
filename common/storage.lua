---@meta

---Persistent JSON storage for the current client or server script.
---Server players also expose this API through player.getData(namespace).
---@class storage
local storage = {}

---Read a key. A missing key returns the default or nil. Tables are independent copies.
---@param key string
---@param default? boolean|number|string|table
---@return boolean|number|string|table|nil
function storage.get(key, default) end

---Write a JSON value. Passing nil removes the key.
---@param key string
---@param value boolean|number|string|table|nil
---@return boolean success True after writing.
function storage.set(key, value) end

---Check whether the key exists. A stored false still counts as present.
---@param key string
---@return boolean
function storage.exists(key) end

---Remove a key. Returns true even if the key was already missing.
---@param key string
---@return boolean success
function storage.delete(key) end

---Add to a numeric value and save the result. Missing counters start at zero.
---@param key string
---@param amount? number Defaults to 1. Negative amounts subtract.
---@return number updated
function storage.increment(key, amount) end

return storage
