local module = require("@luauforge/deferred/gWj")
require("@luauforge/deferred/gWk")

local module2 = require("@luauforge/deferred/gWl")

local fetch = module.fetch
local asPromise = module.asPromise

local function deleteFolder(p2, p3)
	return asPromise((fetch({
		method = "DELETE",
		url = module2.folderUrl(p2),
		analyticsKey = "avatar-folders.delete",
		network = p3,
		decode = function(p4): boolean
			return true
		end
	})))
end

return deleteFolder
