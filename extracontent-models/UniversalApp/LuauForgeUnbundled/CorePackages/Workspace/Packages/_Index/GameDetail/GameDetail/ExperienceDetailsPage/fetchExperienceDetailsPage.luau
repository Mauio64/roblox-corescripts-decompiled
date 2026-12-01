local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/GameDetail/RobloxAppEnums").AppPage
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/GameDetail/SduiSharedUtilities")
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local sduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local sduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceDetailsUrl = require("@game/CorePackages/Workspace/Packages/_Index/GameDetail/GameDetail/ExperienceDetailsPage/getExperienceDetailsUrl")
local getExperienceDetailsPageKey = require("@game/CorePackages/Workspace/Packages/_Index/GameDetail/GameDetail/ExperienceDetailsPage/getExperienceDetailsPageKey")
local fFlagSduiEdpClientTemplateCache = require("@game/CorePackages/Workspace/Packages/_Workspace/GameDetail/SharedFlags").FFlagSduiEdpClientTemplateCache

local function fetchExperienceDetailsPage(p2, p3, p4)
	local v5 = getExperienceDetailsUrl(p2)

	local experience_details_page = require("@game/CorePackages/Workspace/Packages/_Workspace/GameDetail/ServiceContractsProto").apppageplatform.experiencedetails.experience_details_page
	local v6

	if fFlagSduiEdpClientTemplateCache then
		local clientCapabilities = sduiCapabilities.buildClientCapabilities()

		local cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(appPage.ExperienceDetail)

		v6 = {
			contentType = sduiApiStorePostConfigContentType.Proto,
			protoMessage = experience_details_page.ExperienceDetailsPageRequest,
			body = {
				cached_roblox_component_to_template_id = cachedRobloxComponentToTemplateId,
				client_capabilities = clientCapabilities
			}
		}
	end

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local v7 = {
		responseType = sduiResponseType.Protobuf,
		url = v5,
		surfaceKey = appPage.ExperienceDetail,
		configKey = getExperienceDetailsPageKey(p2),
		loadTimer = p3,
		apiProto = experience_details_page.ExperienceDetailsPageResponse,
		postConfig = 0,
		enableTemplateCache = 0
	}

	if not fFlagSduiEdpClientTemplateCache then
		v6 = nil
	end

	v7.postConfig = v6
	v7.enableTemplateCache = fFlagSduiEdpClientTemplateCache and true or nil
	fetchIfNeeded(v7, p4)
end

return fetchExperienceDetailsPage
