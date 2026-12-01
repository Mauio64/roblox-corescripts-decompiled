local module = require("@luauforge/deferred/esR")

local module2 = require("@luauforge/deferred/eth")

return module.createComputed(module2)
