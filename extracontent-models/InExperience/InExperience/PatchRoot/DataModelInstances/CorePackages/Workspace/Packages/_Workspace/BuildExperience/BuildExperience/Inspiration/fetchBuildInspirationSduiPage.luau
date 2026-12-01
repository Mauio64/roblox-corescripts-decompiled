local parent = script:FindFirstAncestor("BuildExperience").Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

local BuildInspirationSession = require(script.Parent.BuildInspirationSession)

local function fetchBuildInspirationSduiPage(data, loadTimer, flag: boolean?)
	local configKey = data.configKey
	local sduiApiStore = getSduiApiStore()

	local _, v = sduiApiStore.getData(configKey)

	if data.ownsSession and (flag or v) and not sduiApiStore.isInFlight(configKey) then
		BuildInspirationSession:Refresh()
	end

	local function buildBody() -- 1 equivalent call inferred from this helper
		return (data.buildBody(BuildInspirationSession:Get()))
	end

	return sduiApiStore.fetchIfNeeded({
		responseType = SduiResponseType.Protobuf,
		url = data.url,
		surfaceKey = AppPage.Build,
		configKey = configKey,
		loadTimer = loadTimer,
		apiProto = data.responseProto,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = data.requestProto,
			body = buildBody() -- inferred equivalent call
		},
		buildRefreshUrl = data.ownsSession and function()
			if not sduiApiStore.isInFlight(configKey) then
				BuildInspirationSession:Refresh()
			end

			return data.url
		end or nil,
		buildRefreshPostBody = buildBody
	}, flag)
end

return fetchBuildInspirationSduiPage
