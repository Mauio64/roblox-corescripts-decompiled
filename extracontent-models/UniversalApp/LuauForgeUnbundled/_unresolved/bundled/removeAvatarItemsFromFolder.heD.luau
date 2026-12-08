local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

require("@luauforge/bundled/heq")
local module2 = require("@luauforge/bundled/hew")
local module3 = require("@luauforge/bundled/hey")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function removeAvatarItemsFromFolder(p2, p3, p4)
	return asPromise((fetch({
		method = "POST",
		url = module2.folderItemsRemoveUrl(p2),
		analyticsKey = "avatar-folders.remove-items",
		body = { itemIds = p3 },
		network = p4,
		decode = function(p5)
			return module3(p5)
		end
	})))
end

return removeAvatarItemsFromFolder
