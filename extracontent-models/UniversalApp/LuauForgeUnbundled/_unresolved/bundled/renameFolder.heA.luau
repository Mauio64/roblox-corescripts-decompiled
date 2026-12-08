local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

require("@luauforge/bundled/heq")
local module2 = require("@luauforge/bundled/hew")
local module3 = require("@luauforge/bundled/hey")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function renameFolder(p2, p3, p4)
	return asPromise((fetch({
		method = "PATCH",
		url = module2.folderUrl(p2),
		analyticsKey = "avatar-folders.rename",
		body = { name = p3 },
		network = p4,
		legacy = true,
		decode = function(p5)
			return module3(p5)
		end
	})))
end

return renameFolder
