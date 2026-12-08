local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url
local v5 = { AccountInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/UrlBuilder").UrlBuilder.static.settings.account }

return {
	AccountInfo = "AccountInfo",
	getReturnPath = function(p2)
		local v6 = v5[p2]

		if not v6 then
			return nil
		end

		local v7 = v6()
		local WWW_URL = url.WWW_URL

		if string.sub(v7, 1, #WWW_URL) == WWW_URL then
			return "/" .. string.sub(v7, #WWW_URL + 1)
		end

		return nil
	end,
	PAGES = v5,
	toReturnPath = function(value, list)
		if string.sub(value, 1, #list) == list then
			return "/" .. string.sub(value, #list + 1)
		end

		return nil
	end
}
