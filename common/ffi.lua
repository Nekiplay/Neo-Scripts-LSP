---@meta

---@class ffi.ctype
---@field name string
---@field size integer
---@field alignment integer

---Fields follow the C declaration. Arrays use zero-based indices.
---@class ffi.cdata
---@field [string] number|boolean|ffi.cdata|nil
---@field [integer] number|boolean|ffi.cdata|nil
---@operator add(integer): ffi.cdata

---@class ffi.layout
---@field name string
---@field layout string[][] Ordered pairs of field name and C type.
---@field packed? boolean
---@field union? boolean

---@alias ffi.argument number|boolean|string|ffi.cdata|nil
---@alias ffi.result number|boolean|ffi.cdata|nil

---Call a symbol with dot syntax. A declared struct parameter takes matching cdata
---by value. A pointer takes its address. Struct results are independent cdata.
---@class ffi.library
---@field [string] fun(...: ffi.argument): ffi.result

---@class ffi
---@field os string
---@field C ffi.library Current process symbols.
local ffi = {}

---Declare C types and prototypes before calling symbols. A trailing ... permits
---extra arguments. Other prototypes require exactly the declared argument count.
---@overload fun(def: nil, config: ffi.layout): string
---@param def string
function ffi.cdef(def) end

---@param name string
---@return ffi.library
function ffi.load(name) end

---@param type string
---@param count? integer
---@return ffi.cdata
function ffi.new(type, count) end

---@param type string
---@param ptr ffi.cdata|number
---@return ffi.cdata
function ffi.cast(type, ptr) end

---@param type string|ffi.ctype|ffi.cdata
---@return integer
function ffi.sizeof(type) end

---@param type string|ffi.cdata
---@return ffi.ctype?
function ffi.typeof(type) end

---@param ptr ffi.cdata
---@param len? integer
---@return string?
function ffi.string(ptr, len) end

---@param dest ffi.cdata|number
---@param src ffi.cdata|string|number
---@param len? integer
function ffi.copy(dest, src, len) end

---@param dest ffi.cdata|number
---@param len integer
---@param value? integer
function ffi.fill(dest, len, value) end

---All declared parameters are forwarded in order. Structs by value are independent
---cdata copies. Cast pointers to read or update the referenced struct.
---Return matching cdata for a struct result. Keep the callback pointer alive
---until the native library stops calling it.
---@param prototype string C signature, e.g. "Point(Point, Point)" or "Point(int, ...)".
---@param callback fun(...: ffi.result): ffi.result First Lua result is passed to C. Void callbacks may omit it.
---@param extraTypes? string[] Required only for C ... on x86-64. List the extra C types in order, identical for every call. Use {} for no extras.
---@return ffi.cdata pointer
function ffi.callback(prototype, callback, extraTypes) end

---@param data ffi.cdata
---@param finalizer? fun(data: ffi.cdata)
---@return ffi.cdata
function ffi.gc(data, finalizer) end

---@param type string|ffi.ctype
---@param mt table
---@return string
function ffi.metatype(type, mt) end

return ffi
