local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/RobloxAppEnums").AppPage
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities")
local sduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

local BuildInspirationSession = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationSession")

local function fetchBuildInspirationSduiPage(data, p2, p3)
	local configKey = data.configKey
	local sduiApiStore = getSduiApiStore()

	local data2, v5 = sduiApiStore.getData(configKey)

	if data.ownsSession and (p3 or v5) and not sduiApiStore.isInFlight(configKey) then
		BuildInspirationSession:Refresh()
	end

	local function buildBody()
		return data.buildBody(BuildInspirationSession:Get())
	end
	return sduiApiStore.fetchIfNeeded({
		responseType = sduiResponseType.Protobuf,
		url = data.url,
		surfaceKey = appPage.Build,
		configKey = configKey,
		loadTimer = p2,
		apiProto = data.responseProto,
		postConfig = {
			contentType = sduiApiStorePostConfigContentType.Proto,
			protoMessage = data.requestProto,
			body = data.buildBody(BuildInspirationSession:Get())
		},
		buildRefreshUrl = data.ownsSession and function()
			if not sduiApiStore.isInFlight(configKey) then
				BuildInspirationSession:Refresh()
			end

			return data.url
		end or nil,
		buildRefreshPostBody = buildBody
	}, p3)
end

return fetchBuildInspirationSduiPage
