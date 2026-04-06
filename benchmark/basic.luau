local kmp = require("../src")
local text = string.rep("a", 200000) .. "b"
local pattern = string.rep("a", 99999) .. "b"
local t0 = os.clock()
local res = kmp.findFirst(text, pattern)
local t1 = os.clock()
print("Result:", res)
print("Time:", t1 - t0)