local kmp = require("../src")

for pos in kmp.iter("aaaaaa", "aa") do
    print(pos)
end