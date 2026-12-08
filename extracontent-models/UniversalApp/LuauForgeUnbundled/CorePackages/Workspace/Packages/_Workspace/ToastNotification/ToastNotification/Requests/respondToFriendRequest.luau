local HttpService = game:GetService("HttpService")

local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/ToastNotification/HttpRequest")
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/ToastNotification/Http").Url

return function(p2, p3)
	return HttpRequest.config({
		requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
		maxRetryCount = 0
	})(
		string.format(
			"%s/users/%s/%s-friend-request",
			url.FRIEND_URL,
			tostring(p2),
			p3 and "accept" or "decline"
		),
		"POST",
		{ postBody = HttpService:JSONEncode({}) }
	)
end
