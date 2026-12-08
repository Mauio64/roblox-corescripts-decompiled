local urlBuilder = require("@luauforge/bundled/fZf").UrlBuilder
local url = require("@luauforge/bundled/fZg").Url
local module = require("@luauforge/bundled/fZh")

local v5 = urlBuilder.new({ base = url.APIS_URL, path = module.ApiName })

local function getCampaignPageUrl()
	return v5()
end

return getCampaignPageUrl
