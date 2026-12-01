local omniFeedService = require("@luauforge/bundled/dLd").OmniFeedService

local module = require("@luauforge/bundled/iBw")

local function makeOmniFeedService()
	local omniFeedService2 = omniFeedService.get()
	omniFeedService2:initialize(module)
	return omniFeedService2
end

return makeOmniFeedService
