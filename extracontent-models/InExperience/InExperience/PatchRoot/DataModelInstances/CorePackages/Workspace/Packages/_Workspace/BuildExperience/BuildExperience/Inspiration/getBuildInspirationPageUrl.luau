local parent = script:FindFirstAncestor("BuildExperience").Parent

local Http = require(parent.Http)
local Url = Http.Url
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder.new({
	base = Url.APIS_URL,
	path = "landing-page-api/v1/build-page"
})

local function getBuildInspirationPageUrl()
	return urlBuilder()
end

return getBuildInspirationPageUrl
