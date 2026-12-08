local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

local module2 = require("@luauforge/bundled/hew")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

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
