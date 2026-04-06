local kmp = require("../src")
local text = string.rep("ab", 100000)
local pattern = "ab"
local t0 = os.clock()
local count = 0

for pos in kmp.iter(text, pattern) do
    count += 1
end

local t1 = os.clock()
print("Matches:", count)
print("Time:", t1 - t0)