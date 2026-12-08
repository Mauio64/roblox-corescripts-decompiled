local urlBuilder = require("@luauforge/bundled/elm").UrlBuilder
local url = require("@luauforge/bundled/eln").Url
local module = require("@luauforge/bundled/elj")

local v5 = urlBuilder.new({ base = url.APIS_URL, path = module.ItemDetailsSduiUrl })

local function getItemDetailsPageUrl()
	return v5()
end

return getItemDetailsPageUrl
