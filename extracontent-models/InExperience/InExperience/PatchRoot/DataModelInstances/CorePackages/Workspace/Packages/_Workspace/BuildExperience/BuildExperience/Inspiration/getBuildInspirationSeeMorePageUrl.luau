local parent = script:FindFirstAncestor("BuildExperience").Parent

local Http = require(parent.Http)
local Url = Http.Url
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder.new({
	base = Url.APIS_URL,
	path = "landing-page-api/spotlight-collection"
})

local function getBuildInspirationSeeMorePageUrl()
	return urlBuilder()
end

return getBuildInspirationSeeMorePageUrl
