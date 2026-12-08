local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

require("@luauforge/bundled/heq")
local module2 = require("@luauforge/bundled/hew")
local module3 = require("@luauforge/bundled/hey")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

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
