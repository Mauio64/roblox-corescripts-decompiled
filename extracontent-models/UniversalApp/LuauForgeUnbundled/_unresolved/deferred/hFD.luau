local module = require("@luauforge/deferred/hFE")
local context = require("@luauforge/deferred/hES").SocialLibraries.Context

return {
	Class = require("@luauforge/deferred/hFF"),
	Context = module,
	connect = context.getConnect(module),
	with = context.getWith(module)
}
