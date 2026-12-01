local urlBuilder = require("@luauforge/bundled/ebg").UrlBuilder
local url = require("@luauforge/bundled/ebh").Url
local module = require("@luauforge/bundled/ebd")

local v5 = urlBuilder.new({ base = url.APIS_URL, path = module.ItemDetailsSduiUrl })

local function getItemDetailsPageUrl()
	return v5()
end

return getItemDetailsPageUrl
