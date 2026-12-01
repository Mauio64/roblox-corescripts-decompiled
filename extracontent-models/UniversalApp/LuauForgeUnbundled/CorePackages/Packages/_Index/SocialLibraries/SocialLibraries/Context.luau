local module = require("@luauforge/deferred/hxi")
local context = require("@luauforge/deferred/hwr").SocialLibraries.Context

return {
	Context = module,
	Provider = module.Provider,
	Consumer = module.Consumer,
	with = context.getWith(module),
	connect = context.getConnect(module)
}
