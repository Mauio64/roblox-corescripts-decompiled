require("@luauforge/bundled/ifA")

require("@luauforge/bundled/ifC")

local module = require("@luauforge/bundled/ifE")
local module2 = require("@luauforge/bundled/ifG")
local module3 = require("@luauforge/bundled/ifH")

return table.freeze({
	useRoute = module.useRoute,
	useFocused = module.useFocused,
	useVisible = module2.useVisible,
	useNavigator = module3.useNavigator,
	useState = module3.useState,
	createPath = require("@luauforge/bundled/ifI"),
	defineRoute = require("@luauforge/bundled/ifJ"),
	defineNavigator = require("@luauforge/bundled/ifK"),
	NavigationRoot = require("@luauforge/bundled/ifL")
})
