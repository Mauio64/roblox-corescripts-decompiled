local sduiCapabilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities").SduiCapabilities

local BuildInspirationConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants")
local fetchBuildInspirationSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/fetchBuildInspirationSduiPage")
local getBuildInspirationSeeMorePageKey = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationSeeMorePageKey")
local getBuildInspirationSeeMorePageUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationSeeMorePageUrl")

local function fetchBuildInspirationSeeMorePage(p2, p3, p4)
	local spotlight_collection_page = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ServiceContractsProto").apppageplatform.spotlightcollection.spotlight_collection_page

	return fetchBuildInspirationSduiPage({
		configKey = getBuildInspirationSeeMorePageKey(p2),
		url = getBuildInspirationSeeMorePageUrl(),
		requestProto = spotlight_collection_page.SpotlightCollectionPageRequest,
		responseProto = spotlight_collection_page.SpotlightCollectionPageResponse,
		ownsSession = false,
		buildBody = function(p5)
			return spotlight_collection_page.SpotlightCollectionPageRequest.new({
				spotlight_collection_id = BuildInspirationConstants.SeeMoreCollectionId,
				session_id = p5,
				client_capabilities = sduiCapabilities.buildClientCapabilities(),
				page_parameters = { [BuildInspirationConstants.SeeMoreSortParameter] = p2 }
			})
		end
	}, p3, p4)
end

return fetchBuildInspirationSeeMorePage
