local module = require("@luauforge/bundled/hXx")
require("@luauforge/bundled/hXt")

return module.createContext({
	activationFrameworkState = {},
	dispatch = nil,
	navigation = nil
})
