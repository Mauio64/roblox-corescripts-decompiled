local parent = script:FindFirstAncestor("VrCommon").Parent

local Http = require(parent.Http)
local Url = Http.Url
local UrlBuilder = require(parent.UrlBuilder)
local pages = { AccountInfo = UrlBuilder.UrlBuilder.static.settings.account }

local function toReturnPath(value: string, WWW_URL: string) -- 1 equivalent call inferred from this helper
	if string.sub(value, 1, #WWW_URL) == WWW_URL then
		return "/" .. string.sub(value, #WWW_URL + 1)
	end

	return nil
end

return {
	AccountInfo = "AccountInfo",
	getReturnPath = function(p: string)
		local v = pages[p]

		if not v then
			return nil
		end

		return toReturnPath(v(), Url.WWW_URL) -- inferred equivalent call
	end,
	PAGES = pages,
	toReturnPath = toReturnPath
}
