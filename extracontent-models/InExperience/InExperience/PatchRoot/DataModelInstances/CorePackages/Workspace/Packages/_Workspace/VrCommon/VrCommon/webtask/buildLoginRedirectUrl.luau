local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("VrCommon").Parent

local Http = require(parent.Http)
local Url = Http.Url

local function isSameSitePath(value: string): boolean -- 1 equivalent call inferred from this helper
	return string.sub(value, 1, 1) == "/"
		and string.find(string.sub(value, 2, 2), "[/\\]") == nil
		and string.find(value, "[%s%c]") == nil
end

local function buildLoginRedirectUrl(value: string, p: string, p2: number)
	if not isSameSitePath(value) then -- inferred equivalent call
		error("buildLoginRedirectUrl: returnPath must be a same-site relative path", 2)
	end

	local joined = table.concat(
		{
			`at={HttpService:UrlEncode(p)}`,
			`returnUrl={HttpService:UrlEncode(value)}`,
			`tuid={HttpService:UrlEncode((tostring(p2)))}`
		},
		"&"
	)

	return `{Url.WWW_URL}login-redirect/v2?{joined}`
end

return buildLoginRedirectUrl
