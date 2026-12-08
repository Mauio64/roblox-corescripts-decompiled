local module = require("@luauforge/deferred/hFJ")
local context = require("@luauforge/deferred/hES").SocialLibraries.Context

return {
	Context = module,
	Provider = module.Provider,
	Consumer = module.Consumer,
	with = context.getWith(module),
	connect = context.getConnect(module)
}
