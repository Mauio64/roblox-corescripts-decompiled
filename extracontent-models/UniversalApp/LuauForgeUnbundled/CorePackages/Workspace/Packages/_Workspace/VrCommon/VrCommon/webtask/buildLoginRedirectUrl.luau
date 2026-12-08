local HttpService = game:GetService("HttpService")

local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url

local function isSameSitePath(value): boolean
	return string.sub(value, 1, 1) == "/"
		and string.find(string.sub(value, 2, 2), "[/\\]") == nil
		and string.find(value, "[%s%c]") == nil
end

local function buildLoginRedirectUrl(value, p2, p3)
	local v5

	if string.sub(value, 1, 1) == "/" and string.find(string.sub(value, 2, 2), "[/\\]") == nil then
		v5 = string.find(value, "[%s%c]") == nil
	else
		v5 = false
	end

	if not v5 then
		error("buildLoginRedirectUrl: returnPath must be a same-site relative path", 2)
	end

	local joined = table.concat(
		{
			`at={HttpService:UrlEncode(p2)}`,
			`returnUrl={HttpService:UrlEncode(value)}`,
			`tuid={HttpService:UrlEncode((tostring(p3)))}`
		},
		"&"
	)

	return `{url.WWW_URL}login-redirect/v2?{joined}`
end

return buildLoginRedirectUrl
