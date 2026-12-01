local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local getGroupSduiPageConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")

local frozen = table.freeze({
	expanded = "GROUP_SIDEBAR_PRESENTATION_EXPANDED",
	compactTouch = "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
})

local frozen2 = table.freeze({
	getDecodedResponse = function(): nil
		return nil
	end
})

local function fetchGroupSduiPage(data, p2, p3, staleTimeSec)
	local page = getGroupSduiPageConfig.pages[data.page]

	local group = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/ServiceContractsProto").apppageplatform.groups[page.protoModule]
	local v5 = group[`{page.protoMessage}Request`]
	local v6 = {
		group_id = data.groupId,
		client_capabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities(),
		cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(data.surfaceKey)
	}

	if page.hasPresentation then
		v6.presentation = frozen[data.presentation or "expanded"]
	end

	local sduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
	local v7 = v5.new(v6)
	local v8

	if page.requestContentType == sduiApiStorePostConfigContentType.Proto then
		v8 = {
			contentType = sduiApiStorePostConfigContentType.Proto,
			protoMessage = v5,
			body = v7
		}
	else
		v8 = {
			contentType = sduiApiStorePostConfigContentType.Json,
			body = v5.jsonEncode(v7)
		}
	end

	local fetchIfNeeded = SduiSharedUtilities.getSduiApiStore().fetchIfNeeded
	local v9 = {
		responseType = SduiSharedUtilities.SduiResponseType.Protobuf,
		url = data.url,
		surfaceKey = data.surfaceKey,
		configKey = data.configKey,
		loadTimer = p2,
		apiProto = group[`{page.protoMessage}Response`],
		postConfig = v8,
		enableTemplateCache = true,
		allowNoConfigsBuilt = page.allowNoConfigsBuilt,
		cacheSingleEntryWithIdentifier = page.cacheSingleEntryWithIdentifier,
		recoverFromError = 0,
		replaceOnFetch = 0,
		staleTimeSec = 0
	}
	local v10 = if page.keepsSavedPage then frozen2 else nil
	v9.recoverFromError = v10

	v9.replaceOnFetch = page.replacesSavedEntries
	v9.staleTimeSec = staleTimeSec
	return fetchIfNeeded(v9, p3)
end

return fetchGroupSduiPage
