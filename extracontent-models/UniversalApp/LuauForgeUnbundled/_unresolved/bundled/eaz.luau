local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/eaB")

local v5 = {
	activeCategoryId = module2.createSignal(nil),
	activeSubcategoryId = module2.createSignal(nil)
}

return { Context = module.createContext(v5) }
