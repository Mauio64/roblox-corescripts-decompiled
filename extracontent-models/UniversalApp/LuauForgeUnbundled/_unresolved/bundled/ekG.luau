local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/ekI")

local v5 = {
	activeCategoryId = module2.createSignal(nil),
	activeSubcategoryId = module2.createSignal(nil)
}

return { Context = module.createContext(v5) }
