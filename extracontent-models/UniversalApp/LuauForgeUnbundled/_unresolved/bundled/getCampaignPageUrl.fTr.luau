local urlBuilder = require("@luauforge/bundled/fTs").UrlBuilder
local url = require("@luauforge/bundled/fTt").Url
local module = require("@luauforge/bundled/fTu")

local v5 = urlBuilder.new({ base = url.APIS_URL, path = module.ApiName })

local function getCampaignPageUrl()
	return v5()
end

return getCampaignPageUrl
