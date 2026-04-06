function to_byte(s : string) : {number}
    local n = #s
    local t = table.create(n)
    
    for i = 1, n do
        t[i] = string.byte(s, i)
    end

    return t
end

return to_byte