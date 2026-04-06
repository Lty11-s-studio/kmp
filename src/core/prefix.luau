local Prefix = {}

function Prefix.build(p : {number}) : {number}
    local m = #p
    local lps = table.create(m, 0)
    local len = 0
    local i = 2

    while i <= m do
        if p[i] == p[len + 1] then 
            len += 1
            lps[i] = len
            i += 1
        else
            if len ~= 0 then 
                len = lps[len]
            else 
                lps[i] = 0
                i += 1
            end
        end
    end
    
    return lps
end

return Prefix