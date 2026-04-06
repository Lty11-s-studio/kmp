local Prefix = require("@src/core/prefix")
local Iter = {}

function Iter.new(t: {number}, p: {number}) : () -> number?
    local n = #t
    local m = #p
    local lps = Prefix.build(p)

    local i, j = 1, 1

    return function()
        while i <= n do
            if t[i] == p[j] then
                i += 1
                j += 1
                if j > m then
                    local pos = i - m
                    j = lps[j - 1] + 1
                    return pos
                end
            else
                if j ~= 1 then
                    j = lps[j - 1] + 1
                else
                    i += 1
                end
            end
        end
        return nil
    end
end

return Iter