local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

require("@luauforge/bundled/heq")
local module2 = require("@luauforge/bundled/hew")
local module3 = require("@luauforge/bundled/hey")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function addAvatarItemsToFolder(p2, p3, p4)
	return asPromise((fetch({
		method = "POST",
		url = module2.folderItemsUrl(p2),
		analyticsKey = "avatar-folders.add-items",
		body = { itemIds = p3 },
		network = p4,
		decode = function(p5)
			return module3(p5)
		end
	})))
end

return addAvatarItemsToFolder
