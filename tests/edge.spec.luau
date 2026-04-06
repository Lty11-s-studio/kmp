local kmp = require("../src")
assert(#kmp.findAll("", "a") == 0)
assert(#kmp.findAll("abc", "") == 0)
assert(kmp.findFirst("abc", "z") == nil)