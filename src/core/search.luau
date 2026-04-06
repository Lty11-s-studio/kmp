local Prefix = require("@src/core/prefix")
local Search = {}

function Search.all(t: {number}, p: {number}): {number}
    local n = #t
    local m = #p

    if m == 0 then 
        return {} 
    end

    local lps = Prefix.build(p)
    local res = {}
    local i = 1
    local j = 1

    while i <= n do
        if t[i] == p[j] then
            i += 1
            j += 1
            if j > m then
                res[#res + 1] = i - m
                j = lps[j - 1] + 1
            end
        else
            if j ~= 1 then
                j = lps[j - 1] + 1
            else
                i += 1
            end
        end
    end
    return res
end

function Search.first(t: {number}, p: {number}): number?
    local n = #t
    local m = #p

    if m == 0 then 
        return nil 
    end

    local lps = Prefix.build(p)
    local i = 1
    local j = 1
    while i <= n do
        if t[i] == p[j] then
            i += 1
            j += 1
            if j > m then
                return i - m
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

return Search