local url = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Http").Url
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/UrlBuilder").UrlBuilder.new({
	base = url.APIS_URL,
	path = "landing-page-api/spotlight-collection"
})

local function getBuildInspirationSeeMorePageUrl()
	return urlBuilder()
end

return getBuildInspirationSeeMorePageUrl
