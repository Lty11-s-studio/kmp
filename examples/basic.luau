local kmp = require("../src")
local text = "ababcabcabababd"
local pattern = "ababd"
local res = kmp.findAll(text, pattern)

for _, v in ipairs(res) do
    print("Match at:", v)
end