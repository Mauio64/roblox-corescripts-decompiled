require("@luauforge/bundled/ipD")

local module = require("@luauforge/bundled/ipF")
local module2 = require("@luauforge/bundled/ipG")

return table.freeze({
	tab = module.tab,
	page = module.page,
	overlay = module.overlay,
	root = module2.root,
	stack = module2.stack,
	switch = module2.switch
})
