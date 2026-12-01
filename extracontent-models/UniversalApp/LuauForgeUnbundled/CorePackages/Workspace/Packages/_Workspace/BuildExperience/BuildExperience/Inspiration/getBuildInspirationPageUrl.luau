local url = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Http").Url
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/UrlBuilder").UrlBuilder.new({
	base = url.APIS_URL,
	path = "landing-page-api/v1/build-page"
})

local function getBuildInspirationPageUrl()
	return urlBuilder()
end

return getBuildInspirationPageUrl
