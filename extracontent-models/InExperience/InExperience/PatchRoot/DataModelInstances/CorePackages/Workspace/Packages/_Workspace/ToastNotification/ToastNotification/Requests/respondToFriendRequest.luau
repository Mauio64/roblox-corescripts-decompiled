local parent = script:FindFirstAncestor("ToastNotification").Parent

local HttpService = game:GetService("HttpService")

local HttpRequest = require(parent.HttpRequest)
local Http = require(parent.Http)
local Url = Http.Url

return function(p, flag: boolean)
	return HttpRequest.config({
		requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
		maxRetryCount = 0
	})(
		string.format("%s/users/%s/%s-friend-request", Url.FRIEND_URL, tostring(p), flag and "accept" or "decline"),
		"POST",
		{ postBody = HttpService:JSONEncode({}) }
	)
end
