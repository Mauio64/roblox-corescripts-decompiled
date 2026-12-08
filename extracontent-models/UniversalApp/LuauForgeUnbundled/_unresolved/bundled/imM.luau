local module = require("@luauforge/bundled/imN")
return {
	Hooks = {
		useInitializeCrossPlaySettings = require("@luauforge/bundled/ins"),
		useCrossPlaySettings = module
	},
	Reducers = { CrossPlaySettings = require("@luauforge/bundled/inr") }
}
