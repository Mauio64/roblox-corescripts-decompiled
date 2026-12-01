local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url
local urlBuilder = require("@luauforge/bundled/hTg").UrlBuilder.new({
	base = url.APIS_URL,
	path = "payments-ui-data-fetcher-service/v1/buy-robux-sdui-page"
})

local function getBuyRobuxSduiPageUrl()
	return urlBuilder()
end

return getBuyRobuxSduiPageUrl
