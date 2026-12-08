local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/LuauPolyfill")

require("@luauforge/bundled/heq")
local module2 = require("@luauforge/bundled/hew")
local module3 = require("@luauforge/bundled/hey")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function getFolders(p2)
	return asPromise((fetch({
		method = "GET",
		url = module2.foldersUrl(),
		analyticsKey = "avatar-folders.get",
		network = p2,
		decode = function(p3)
			local result = {}

			if p3 ~= nil and p3.folders ~= nil then
				for k, folder in p3.folders do
					table.insert(result, module3(folder))
				end
			end

			return result
		end
	})))
end

return getFolders
