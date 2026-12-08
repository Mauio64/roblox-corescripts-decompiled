local omniFeedService = require("@luauforge/bundled/dNY").OmniFeedService

local module = require("@luauforge/bundled/iJD")

local function makeOmniFeedService()
	local omniFeedService2 = omniFeedService.get()
	omniFeedService2:initialize(module)
	return omniFeedService2
end

return makeOmniFeedService
