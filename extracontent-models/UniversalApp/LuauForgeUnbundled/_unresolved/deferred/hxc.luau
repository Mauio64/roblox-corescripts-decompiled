local module = require("@luauforge/deferred/hxd")
local context = require("@luauforge/deferred/hwr").SocialLibraries.Context

return {
	Class = require("@luauforge/deferred/hxe"),
	Context = module,
	connect = context.getConnect(module),
	with = context.getWith(module)
}
