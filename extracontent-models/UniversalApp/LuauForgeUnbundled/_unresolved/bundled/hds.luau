require("@luauforge/bundled/hdt")
local module = require("@luauforge/bundled/hdv")
local module2 = require("@luauforge/bundled/hdw")
local module3 = require("@luauforge/bundled/hdz")
local module4 = require("@luauforge/bundled/hdE")
return {
	Constants = module,
	UIConfiguration = module3,
	ReactServerUIView = module2,
	Navigation = require("@luauforge/bundled/hdG"),
	Hooks = { useNavigator = module4 }
}
