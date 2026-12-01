local sduiCapabilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities").SduiCapabilities

local BuildInspirationConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants")
local fetchBuildInspirationSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/fetchBuildInspirationSduiPage")
local getBuildInspirationPageUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationPageUrl")

local function fetchBuildInspirationPage(p2, p3)
	local build_page = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ServiceContractsProto").apppageplatform.build.build_page

	return fetchBuildInspirationSduiPage({
		configKey = BuildInspirationConstants.ConfigKey,
		url = getBuildInspirationPageUrl(),
		requestProto = build_page.BuildPageRequest,
		responseProto = build_page.BuildPageResponse,
		ownsSession = true,
		buildBody = function(p4)
			return build_page.BuildPageRequest.new({
				page_id = BuildInspirationConstants.PageId,
				session_id = p4,
				client_capabilities = sduiCapabilities.buildClientCapabilities()
			})
		end
	}, p2, p3)
end

return fetchBuildInspirationPage
