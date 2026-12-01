local parent = script:FindFirstAncestor("BuildExperience").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local getBuildInspirationSeeMorePageUrl = require(script.Parent.getBuildInspirationSeeMorePageUrl)

local function fetchBuildInspirationSeeMorePage(p: string, p2, flag: boolean?)
	local ServiceContractsProto = require(parent.ServiceContractsProto)
	local spotlight_collection_page = ServiceContractsProto.apppageplatform.spotlightcollection.spotlight_collection_page

	return fetchBuildInspirationSduiPage({
		configKey = getBuildInspirationSeeMorePageKey(p),
		url = getBuildInspirationSeeMorePageUrl(),
		requestProto = spotlight_collection_page.SpotlightCollectionPageRequest,
		responseProto = spotlight_collection_page.SpotlightCollectionPageResponse,
		ownsSession = false,
		buildBody = function(session_id)
			return spotlight_collection_page.SpotlightCollectionPageRequest.new({
				spotlight_collection_id = BuildInspirationConstants.SeeMoreCollectionId,
				session_id = session_id,
				client_capabilities = SduiCapabilities.buildClientCapabilities(),
				page_parameters = { [BuildInspirationConstants.SeeMoreSortParameter] = p }
			})
		end
	}, p2, flag)
end

return fetchBuildInspirationSeeMorePage
