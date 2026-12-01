local parent = script:FindFirstAncestor("Groups").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getGroupSduiPageConfig = require(script.Parent.getGroupSduiPageConfig)

local frozen = table.freeze({
	expanded = "GROUP_SIDEBAR_PRESENTATION_EXPANDED",
	compactTouch = "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH"
})

local frozen2 = table.freeze({
	getDecodedResponse = function(): nil
		return nil
	end
})

local function fetchGroupSduiPage(data, loadTimer, flag: boolean?, staleTimeSec: number?)
	local page = getGroupSduiPageConfig.pages[data.page]

	local ServiceContractsProto = require(parent.ServiceContractsProto)

	local group = ServiceContractsProto.apppageplatform.groups[page.protoModule]
	local protoMessage = group[`{page.protoMessage}Request`]
	local v = {
		group_id = data.groupId,
		client_capabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities(),
		cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(data.surfaceKey)
	}

	if page.hasPresentation then
		v.presentation = frozen[data.presentation or "expanded"]
	end

	local sduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
	local body = protoMessage.new(v)
	local postConfig

	if page.requestContentType == sduiApiStorePostConfigContentType.Proto then
		postConfig = {
			contentType = sduiApiStorePostConfigContentType.Proto,
			protoMessage = protoMessage,
			body = body
		}
	else
		postConfig = {
			contentType = sduiApiStorePostConfigContentType.Json,
			body = protoMessage.jsonEncode(body)
		}
	end

	local fetchIfNeeded = SduiSharedUtilities.getSduiApiStore().fetchIfNeeded
	local v2 = {
		responseType = SduiSharedUtilities.SduiResponseType.Protobuf,
		url = data.url,
		surfaceKey = data.surfaceKey,
		configKey = data.configKey,
		loadTimer = loadTimer,
		apiProto = group[`{page.protoMessage}Response`],
		postConfig = postConfig,
		enableTemplateCache = true,
		allowNoConfigsBuilt = page.allowNoConfigsBuilt,
		cacheSingleEntryWithIdentifier = page.cacheSingleEntryWithIdentifier,
		recoverFromError = 0,
		replaceOnFetch = 0,
		staleTimeSec = 0
	}
	local recoverFromError

	if page.keepsSavedPage then
		recoverFromError = frozen2
	end

	v2.recoverFromError = recoverFromError

	v2.replaceOnFetch = page.replacesSavedEntries
	v2.staleTimeSec = staleTimeSec
	return fetchIfNeeded(v2, flag)
end

return fetchGroupSduiPage
