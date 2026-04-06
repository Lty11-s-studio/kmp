local kmp = require("../src")
assert(#kmp.findAll("aaaaa", "aa") == 4)
assert(kmp.findFirst("abcde", "cd") == 3)
