local parent = script:FindFirstAncestor("Groups").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getGroupSduiPageConfig = require(script.Parent.getGroupSduiPageConfig)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane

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

	local function readInputData(p, p2: string) -- 2 equivalent calls inferred from this helper
		local kind = p and p.input_data and p.input_data.kind
		return if kind and kind.type == p2 then kind.value else nil
	end

	local function readExperiencesPageToken(p) -- 2 equivalent calls inferred from this helper
		local inputData = readInputData(p and p.page_entries[1], "group_overview_pane") -- inferred equivalent call
		local groupExperiences = inputData and inputData.entry_map.groupExperiences
		local inputData2 = readInputData(groupExperiences, "group_experiences") -- inferred equivalent call
		local next_page_token = inputData2 and inputData2.carousel and inputData2.carousel.next_page_token

		if next_page_token and next_page_token ~= "" then
			return next_page_token
		end

		return nil
	end

	local function buildPageBody(experiences_page_token: string?)
		local clone = table.clone(v)
		clone.cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(data.surfaceKey)
		clone.experiences_page_token = experiences_page_token
		local v2 = protoMessage.new(clone)

		if page.requestContentType == sduiApiStorePostConfigContentType.Proto then
			return v2
		end

		return (protoMessage.jsonEncode(v2))
	end

	local pagesExperiences = FFlagEnableGroupOverviewPane and page.pagesExperiences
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
		clearOnEmptyResponse = 0,
		staleTimeSec = 0,
		buildNextPageUrl = 0,
		buildNextPagePostBody = 0,
		buildRefreshUrl = 0,
		buildRefreshPostBody = 0
	}
	local recoverFromError

	if page.keepsSavedPage then
		recoverFromError = frozen2
	end

	v2.recoverFromError = recoverFromError

	v2.replaceOnFetch = page.replacesSavedEntries
	v2.clearOnEmptyResponse = page.clearsSavedPageWhenEmpty
	v2.staleTimeSec = staleTimeSec

	v2.buildNextPageUrl = pagesExperiences and function(p)
		if readExperiencesPageToken(p) then -- inferred equivalent call
			return data.url
		end

		return nil
	end or nil

	v2.buildNextPagePostBody = pagesExperiences and function(p)
		local experiences_page_token = readExperiencesPageToken(p) -- inferred equivalent call

		if experiences_page_token then
			return buildPageBody(experiences_page_token)
		end

		return nil
	end or nil

	v2.buildRefreshUrl = pagesExperiences and function()
		return data.url
	end or nil

	v2.buildRefreshPostBody = pagesExperiences and function()
		return buildPageBody(nil)
	end or nil
	return fetchIfNeeded(v2, flag)
end

return fetchGroupSduiPage
