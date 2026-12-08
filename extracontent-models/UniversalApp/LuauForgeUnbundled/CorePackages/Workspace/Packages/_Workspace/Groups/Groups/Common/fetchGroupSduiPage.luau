local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local getGroupSduiPageConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local fFlagEnableGroupOverviewPane = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupOverviewPane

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

	local function readInputData(p4, p5)
		local kind = p4 and p4.input_data and p4.input_data.kind

		if kind and kind.type == p5 then
			return kind.value
		end

		return nil
	end

	local function readExperiencesPageToken(p4)
		local v9 = p4 and p4.page_entries[1]
		local kind = v9 and v9.input_data and v9.input_data.kind
		local value = if kind and kind.type == "group_overview_pane" then kind.value else nil

		local groupExperiences = value and value.entry_map.groupExperiences
		local kind2 = groupExperiences and groupExperiences.input_data and groupExperiences.input_data.kind
		local value2 = if kind2 and kind2.type == "group_experiences" then kind2.value else nil

		local next_page_token = value2 and value2.carousel and value2.carousel.next_page_token

		if next_page_token and next_page_token ~= "" then
			return next_page_token
		end

		return nil
	end

	local function buildPageBody(experiences_page_token)
		local clone = table.clone(v6)
		clone.cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(data.surfaceKey)
		clone.experiences_page_token = experiences_page_token
		local v9 = v5.new(clone)

		if page.requestContentType == sduiApiStorePostConfigContentType.Proto then
			return v9
		end

		return (v5.jsonEncode(v9))
	end

	local pagesExperiences = fFlagEnableGroupOverviewPane and page.pagesExperiences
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
		clearOnEmptyResponse = 0,
		staleTimeSec = 0,
		buildNextPageUrl = 0,
		buildNextPagePostBody = 0,
		buildRefreshUrl = 0,
		buildRefreshPostBody = 0
	}
	local v10 = if page.keepsSavedPage then frozen2 else nil
	v9.recoverFromError = v10

	v9.replaceOnFetch = page.replacesSavedEntries
	v9.clearOnEmptyResponse = page.clearsSavedPageWhenEmpty
	v9.staleTimeSec = staleTimeSec

	v9.buildNextPageUrl = pagesExperiences and function(p4)
		local v11 = p4 and p4.page_entries[1]
		local kind = v11 and v11.input_data and v11.input_data.kind
		local value = if kind and kind.type == "group_overview_pane" then kind.value else nil

		local groupExperiences = value and value.entry_map.groupExperiences
		local kind2 = groupExperiences and groupExperiences.input_data and groupExperiences.input_data.kind
		local value2 = if kind2 and kind2.type == "group_experiences" then kind2.value else nil

		local next_page_token = value2 and value2.carousel and value2.carousel.next_page_token

		if not next_page_token or next_page_token == "" then
			next_page_token = nil
		end

		if next_page_token then
			return data.url
		end

		return nil
	end or nil

	v9.buildNextPagePostBody = pagesExperiences and function(p4)
		local v11 = p4 and p4.page_entries[1]
		local kind = v11 and v11.input_data and v11.input_data.kind
		local value = if kind and kind.type == "group_overview_pane" then kind.value else nil

		local groupExperiences = value and value.entry_map.groupExperiences
		local kind2 = groupExperiences and groupExperiences.input_data and groupExperiences.input_data.kind
		local value2 = if kind2 and kind2.type == "group_experiences" then kind2.value else nil

		local next_page_token = value2 and value2.carousel and value2.carousel.next_page_token

		if not next_page_token or next_page_token == "" then
			next_page_token = nil
		end

		if next_page_token then
			return buildPageBody(next_page_token)
		end

		return nil
	end or nil

	v9.buildRefreshUrl = pagesExperiences and function()
		return data.url
	end or nil

	v9.buildRefreshPostBody = pagesExperiences and function()
		return buildPageBody(nil)
	end or nil
	return fetchIfNeeded(v9, p3)
end

return fetchGroupSduiPage
