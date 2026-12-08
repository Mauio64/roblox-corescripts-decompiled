local module = require("@luauforge/bundled/gwp")

require("@luauforge/bundled/gAo")

return module.createContext({
	state = {},
	dispatch = nil,
	parentNavigation = nil,
	showLoginModalization = false,
	isPageVisible = true,
	eventOrigin = nil
})
