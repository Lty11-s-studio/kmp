local to_bytes = require("@self/utils/to_byte")
local search = require("@self/core/search")
local iter = require("@self/core/iterator")

local module = {}

function module.findAll(text: string, pattern: string): {number}
    return search.all(to_bytes(text), to_bytes(pattern))
end

function module.findFirst(text: string, pattern: string): number?
    return search.first(to_bytes(text), to_bytes(pattern))
end

function module.iter(text: string, pattern: string)
    return iter.new(to_bytes(text), to_bytes(pattern))
end

return module