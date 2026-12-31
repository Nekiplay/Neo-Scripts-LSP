---@meta

---@class DjlModelInfo
---@field id string
---@field input_shape? integer
---@field device string Selected PyTorch device, e.g. cpu() or gpu(0).

---@class djl
local djl = {}

---@param id string
---@param config table
---@return table
function djl.create_model(id, config) end

---@param id string
---@return DjlModelInfo?
function djl.get_model_info(id) end

---@param id string
---@param config table
---@param train_data table
---@param test_data? table
---@param callback? function
---@return boolean
function djl.train(id, config, train_data, test_data, callback) end

---@param id string
---@param input table
---@return table
function djl.predict(id, input) end

---@param id string
---@param path string
---@return boolean
function djl.save_model(id, path) end

---@param id string
---@param path string
---@param config? table
---@return boolean
function djl.load_model(id, path, config) end

---@param id string
---@return boolean
function djl.close(id) end

return djl
