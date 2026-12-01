local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local Http = require(parent.Http)
local Url = Http.Url
require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)

local v = urlBuilder.new({
	base = Url.APIS_URL,
	path = "experience-store/v1beta1/universes/{universeId}/game-item-details"
})

local v2 = urlBuilder.new({ base = Url.APIS_URL, path = "landing-page-api/mock-api" })

local function getGameItemDetailsUrl(data)
	if FStringDebugGameItemDetailsMockPageIdentifier == "" then
		return urlBuilder.addQueryString(v({ universeId = data.universeId }), {
			itemId = data.itemId,
			itemType = data.itemType
		})
	end

	return urlBuilder.addQueryString(v2(), {
		pageidentifier = FStringDebugGameItemDetailsMockPageIdentifier
	})
end

return getGameItemDetailsUrl
