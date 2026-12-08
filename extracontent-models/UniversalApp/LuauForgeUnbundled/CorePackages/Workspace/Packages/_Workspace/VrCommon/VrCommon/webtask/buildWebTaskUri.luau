local HttpService = game:GetService("HttpService")

local function buildWebTaskUri(p2)
	return `ovrweb://webtask?uri={HttpService:UrlEncode(p2)}`
end

return buildWebTaskUri
