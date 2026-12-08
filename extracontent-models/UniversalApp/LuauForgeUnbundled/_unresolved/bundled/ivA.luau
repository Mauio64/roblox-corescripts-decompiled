local module = require("@luauforge/bundled/ivB")

return {
	Components = { SupportRegionAvatarOverlayContainer = require("@luauforge/bundled/ivE") },
	Hooks = { useOverlayFocusNavigationBindings = require("@luauforge/bundled/iwt") },
	Providers = { SupportOverlayMonolithDependenciesContext = module }
}
