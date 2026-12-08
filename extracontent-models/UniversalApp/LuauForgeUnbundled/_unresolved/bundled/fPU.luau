local module = require("@luauforge/bundled/fPV")

local module2 = require("@luauforge/bundled/fPW")

return { GetRobuxVirtualItemStore = module.createComputed(module2) }
