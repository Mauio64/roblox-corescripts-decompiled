local module = require("@luauforge/deferred/gWj")
require("@luauforge/deferred/gWk")

require("@luauforge/deferred/gWf")
local module2 = require("@luauforge/deferred/gWl")
local module3 = require("@luauforge/deferred/gWn")

local fetch = module.fetch
local asPromise = module.asPromise

local function createFolder(p2, p3)
	return asPromise((fetch({
		method = "POST",
		url = module2.foldersUrl(),
		analyticsKey = "avatar-folders.create",
		body = { name = p2 },
		network = p3,
		legacy = true,
		decode = function(p4)
			return module3(p4)
		end
	})))
end

return createFolder
