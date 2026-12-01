local module = require("@luauforge/bundled/fKn")

local module2 = require("@luauforge/bundled/fKo")

return { GetRobuxVirtualItemStore = module.createComputed(module2) }
