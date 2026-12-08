local parent = script:FindFirstAncestor("Groups").Parent

local Http = require(parent.Http)
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags2.FFlagEnableGroupHeader
local SharedFlags3 = require(parent.SharedFlags)
local FFlagSduiAlwaysCacheWithIdentifier = SharedFlags3.FFlagSduiAlwaysCacheWithIdentifier

local function groupsApi(path: string) -- 4 equivalent calls inferred from this helper
	return urlBuilder.new({ base = Http.Url.GROUPS_URL, path = path })
end

local frozen = table.freeze({
	overview = table.freeze({
		surfaceKey = "OverviewPane",
		buildUrl = groupsApi("v1/groups/{groupId}/pages/overview"), -- inferred equivalent call
		configKey = "Groups-OverviewPane-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_overview_page",
		protoMessage = "GroupOverviewPage",
		requestContentType = not FFlagEnableGroupSidebarSdui and "Proto" or nil,
		allowNoConfigsBuilt = true,
		keepsSavedPage = true,
		clearsSavedPageWhenEmpty = FFlagEnableGroupHeader and not FFlagSduiAlwaysCacheWithIdentifier and true or nil,
		pagesExperiences = true
	}),
	sidebar = table.freeze({
		surfaceKey = "GroupSidebar",
		buildUrl = groupsApi("v1/groups/pages/sidebar"), -- inferred equivalent call
		configKey = "Groups-GroupSidebar-{viewer}-{presentation}-{groupId}",
		requiresGroupId = false,
		protoModule = "group_sidebar_page",
		protoMessage = "GroupSidebarPage",
		hasPresentation = true,
		cacheSingleEntryWithIdentifier = true,
		keepsSavedPage = true,
		replacesSavedEntries = true
	}),
	sidebarSection = table.freeze({
		surfaceKey = "GroupSidebarSection",
		buildUrl = groupsApi("v1/groups/{groupId}/pages/sidebar-section"), -- inferred equivalent call
		configKey = "Groups-GroupSidebarSection-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_sidebar_section_page",
		protoMessage = "GroupSidebarSectionPage",
		keepsSavedPage = true
	}),
	header = table.freeze({
		surfaceKey = "GroupHeader",
		buildUrl = groupsApi("v1/groups/{groupId}/pages/header"), -- inferred equivalent call
		configKey = "Groups-GroupHeader-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_header_page",
		protoMessage = "GroupHeaderPage",
		keepsSavedPage = true
	})
})

local function isValidGroupId(p): boolean -- 1 equivalent call inferred from this helper
	return p ~= nil and string.match(tostring(p), "^[1-9]%d*$") ~= nil
end

return table.freeze({
	getGroupSduiPageConfig = function(page: string, p: string, p2, value: string?)
		local v = frozen[page]

		if p2 == nil and v.requiresGroupId or p2 ~= nil and not isValidGroupId(p2) then -- inferred equivalent call
			return nil
		end

		local groupId

		if p2 ~= nil then
			groupId = tostring(p2)
		end

		local presentation = v.hasPresentation and (value or "expanded") or nil
		local v2 = {
			viewer = p == "" and "unknown" or p,
			groupId = groupId or "primary"
		}

		if presentation then
			v2.presentation = presentation
		end

		local configKey = string.gsub(v.configKey, "{(%a+)}", v2)
		return {
			page = page,
			surfaceKey = v.surfaceKey,
			configKey = configKey,
			url = v.buildUrl({ groupId = groupId }),
			groupId = groupId,
			presentation = presentation
		}
	end,
	isValidGroupId = isValidGroupId,
	pages = frozen
})
