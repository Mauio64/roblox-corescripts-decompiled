require("@luauforge/bundled/ifW")

local module = require("@luauforge/bundled/ifY")
local module2 = require("@luauforge/bundled/ifZ")

return table.freeze({
	tab = module.tab,
	page = module.page,
	overlay = module.overlay,
	root = module2.root,
	stack = module2.stack,
	switch = module2.switch
})
