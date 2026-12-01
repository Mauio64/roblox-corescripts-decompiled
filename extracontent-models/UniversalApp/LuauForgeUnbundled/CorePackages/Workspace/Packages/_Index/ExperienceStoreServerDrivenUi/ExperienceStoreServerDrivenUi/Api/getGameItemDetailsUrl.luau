local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/UrlBuilder").UrlBuilder
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Http").Url
require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")

local FStringDebugGameItemDetailsMockPageIdentifier = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FStringDebugGameItemDetailsMockPageIdentifier")

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "experience-store/v1beta1/universes/{universeId}/game-item-details"
})

local v6 = urlBuilder.new({ base = url.APIS_URL, path = "landing-page-api/mock-api" })

local function getGameItemDetailsUrl(data)
	if FStringDebugGameItemDetailsMockPageIdentifier == "" then
		return urlBuilder.addQueryString(v5({ universeId = data.universeId }), {
			itemId = data.itemId,
			itemType = data.itemType
		})
	end

	return urlBuilder.addQueryString(v6(), { pageidentifier = FStringDebugGameItemDetailsMockPageIdentifier })
end

return getGameItemDetailsUrl
