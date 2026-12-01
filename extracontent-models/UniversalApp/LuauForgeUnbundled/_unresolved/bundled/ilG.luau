local module = require("@luauforge/bundled/ilH")

return {
	Components = { SupportRegionAvatarOverlayContainer = require("@luauforge/bundled/ilK") },
	Hooks = { useOverlayFocusNavigationBindings = require("@luauforge/bundled/imz") },
	Providers = { SupportOverlayMonolithDependenciesContext = module }
}
