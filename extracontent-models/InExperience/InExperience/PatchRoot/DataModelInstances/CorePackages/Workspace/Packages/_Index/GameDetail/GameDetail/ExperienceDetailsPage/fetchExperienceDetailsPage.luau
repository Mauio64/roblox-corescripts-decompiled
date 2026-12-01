local parent = script:FindFirstAncestor("GameDetail").Parent
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local getExperienceDetailsUrl = require(script.Parent.getExperienceDetailsUrl)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiEdpClientTemplateCache = SharedFlags.FFlagSduiEdpClientTemplateCache

local function fetchExperienceDetailsPage(p: string, loadTimer, flag: boolean?)
	local experienceDetailsUrl = getExperienceDetailsUrl(p)

	local ServiceContractsProto = require(parent.ServiceContractsProto)
	local experience_details_page = ServiceContractsProto.apppageplatform.experiencedetails.experience_details_page
	local postConfig

	if FFlagSduiEdpClientTemplateCache then
		local clientCapabilities = SduiCapabilities.buildClientCapabilities()

		local cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail)

		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = experience_details_page.ExperienceDetailsPageRequest,
			body = {
				cached_roblox_component_to_template_id = cachedRobloxComponentToTemplateId,
				client_capabilities = clientCapabilities
			}
		}
	end

	local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
	local v = {
		responseType = SduiResponseType.Protobuf,
		url = experienceDetailsUrl,
		surfaceKey = AppPage.ExperienceDetail,
		configKey = getExperienceDetailsPageKey(p),
		loadTimer = loadTimer,
		apiProto = experience_details_page.ExperienceDetailsPageResponse,
		postConfig = 0,
		enableTemplateCache = 0
	}

	if not FFlagSduiEdpClientTemplateCache then
		postConfig = nil
	end

	v.postConfig = postConfig
	v.enableTemplateCache = FFlagSduiEdpClientTemplateCache and true or nil
	fetchIfNeeded(v, flag)
end

return fetchExperienceDetailsPage
