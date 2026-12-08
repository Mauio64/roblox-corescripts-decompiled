local module = require("@luauforge/bundled/igU")
require("@luauforge/bundled/igQ")

return module.createContext({
	activationFrameworkState = {},
	dispatch = nil,
	navigation = nil
})
