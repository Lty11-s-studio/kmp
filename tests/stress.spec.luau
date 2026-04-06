local kmp = require("../src")
local text = string.rep("a", 100000) .. "b"
local pattern = string.rep("a", 99999) .. "b"
local res = kmp.findFirst(text, pattern)
assert(res ~= nil)