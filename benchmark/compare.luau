local kmp = require("../src")
function naive(text, pattern) : number?
    local n, m = #text, #pattern
    for i = 1, n - m + 1 do
        local ok = true
        for j = 1, m do
            if text:sub(i + j - 1, i + j - 1) ~= pattern:sub(j, j) then
                ok = false
                break
            end
        end
        if ok then return i end
    end
    return nil
end

local text = string.rep("a", 500000000) .. "b"
local pattern = string.rep("a", 500000000) .. "b"
local t0 = os.clock()
naive(text, pattern)
local t1 = os.clock()
local t2 = os.clock()
kmp.findFirst(text, pattern)
local t3 = os.clock()
print("Naive:", t1 - t0)
print("KMP  :", t3 - t2)