local module = require("@luauforge/bundled/idg")
return {
	Hooks = {
		useInitializeCrossPlaySettings = require("@luauforge/bundled/idL"),
		useCrossPlaySettings = module
	},
	Reducers = { CrossPlaySettings = require("@luauforge/bundled/idK") }
}
