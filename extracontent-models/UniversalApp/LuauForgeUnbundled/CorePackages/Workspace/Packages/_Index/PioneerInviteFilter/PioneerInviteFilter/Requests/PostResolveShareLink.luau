local HttpService = game:GetService("HttpService")

local url = require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerInviteFilter/Http").Url

return function(callback, p2, p3)
	local jsonEncode = HttpService:JSONEncode({ linkId = p2, linkType = p3 })

	return callback(string.format("%ssharelinks/v1/resolve-link", url.APIS_URL), "POST", {
		postBody = jsonEncode
	})
end
