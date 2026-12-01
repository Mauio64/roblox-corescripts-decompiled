local module = require("@luauforge/bundled/gpo")

require("@luauforge/bundled/gsM")

return module.createContext({
	state = {},
	dispatch = nil,
	parentNavigation = nil,
	showLoginModalization = false,
	isPageVisible = true,
	eventOrigin = nil
})
