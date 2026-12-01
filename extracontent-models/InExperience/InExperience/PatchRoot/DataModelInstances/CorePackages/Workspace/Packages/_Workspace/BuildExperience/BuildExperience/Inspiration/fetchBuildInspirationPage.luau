local parent = script:FindFirstAncestor("BuildExperience").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationSduiPage = require(script.Parent.fetchBuildInspirationSduiPage)
local getBuildInspirationPageUrl = require(script.Parent.getBuildInspirationPageUrl)

local function fetchBuildInspirationPage(p, flag: boolean?)
	local ServiceContractsProto = require(parent.ServiceContractsProto)
	local build_page = ServiceContractsProto.apppageplatform.build.build_page

	return fetchBuildInspirationSduiPage({
		configKey = BuildInspirationConstants.ConfigKey,
		url = getBuildInspirationPageUrl(),
		requestProto = build_page.BuildPageRequest,
		responseProto = build_page.BuildPageResponse,
		ownsSession = true,
		buildBody = function(session_id)
			return build_page.BuildPageRequest.new({
				page_id = BuildInspirationConstants.PageId,
				session_id = session_id,
				client_capabilities = SduiCapabilities.buildClientCapabilities()
			})
		end
	}, p, flag)
end

return fetchBuildInspirationPage
