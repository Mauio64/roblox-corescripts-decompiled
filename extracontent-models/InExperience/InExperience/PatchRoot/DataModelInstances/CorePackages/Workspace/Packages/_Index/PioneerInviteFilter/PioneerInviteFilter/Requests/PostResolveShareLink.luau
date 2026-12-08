local HttpService = game:GetService("HttpService")
local parent = script:FindFirstAncestor("PioneerInviteFilter").Parent

local Http = require(parent.Http)
local Url = Http.Url

return function(callback, linkId: string, linkType: string)
	local jsonEncode = HttpService:JSONEncode({ linkId = linkId, linkType = linkType })

	return callback(string.format("%ssharelinks/v1/resolve-link", Url.APIS_URL), "POST", {
		postBody = jsonEncode
	})
end
