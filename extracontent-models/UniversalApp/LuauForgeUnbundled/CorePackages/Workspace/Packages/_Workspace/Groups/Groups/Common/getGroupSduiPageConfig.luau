local Http = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Http")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder

local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupSidebarSdui
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagEnableGroupHeader
local fFlagSduiAlwaysCacheWithIdentifier = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SharedFlags").FFlagSduiAlwaysCacheWithIdentifier

local function groupsApi(p2)
	return urlBuilder.new({ base = Http.Url.GROUPS_URL, path = p2 })
end
local frozen = table.freeze({
	overview = table.freeze({
		surfaceKey = "OverviewPane",
		buildUrl = urlBuilder.new({
			base = Http.Url.GROUPS_URL,
			path = "v1/groups/{groupId}/pages/overview"
		}),
		configKey = "Groups-OverviewPane-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_overview_page",
		protoMessage = "GroupOverviewPage",
		requestContentType = not fFlagEnableGroupSidebarSdui and "Proto" or nil,
		allowNoConfigsBuilt = true,
		keepsSavedPage = true,
		clearsSavedPageWhenEmpty = fFlagEnableGroupHeader and not fFlagSduiAlwaysCacheWithIdentifier and true or nil,
		pagesExperiences = true
	}),
	sidebar = table.freeze({
		surfaceKey = "GroupSidebar",
		buildUrl = urlBuilder.new({
			base = Http.Url.GROUPS_URL,
			path = "v1/groups/pages/sidebar"
		}),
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
		buildUrl = urlBuilder.new({
			base = Http.Url.GROUPS_URL,
			path = "v1/groups/{groupId}/pages/sidebar-section"
		}),
		configKey = "Groups-GroupSidebarSection-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_sidebar_section_page",
		protoMessage = "GroupSidebarSectionPage",
		keepsSavedPage = true
	}),
	header = table.freeze({
		surfaceKey = "GroupHeader",
		buildUrl = urlBuilder.new({
			base = Http.Url.GROUPS_URL,
			path = "v1/groups/{groupId}/pages/header"
		}),
		configKey = "Groups-GroupHeader-{viewer}-{groupId}",
		requiresGroupId = true,
		protoModule = "group_header_page",
		protoMessage = "GroupHeaderPage",
		keepsSavedPage = true
	})
})

return table.freeze({
	getGroupSduiPageConfig = function(p2, p3, p4, value)
		local v5 = frozen[p2]

		if p4 == nil and v5.requiresGroupId then
			return nil
		end

		if p4 ~= nil then
			local v6 = not (p4 == nil) and string.match(tostring(p4), "^[1-9]%d*$") ~= nil

			if not v6 then
				return nil
			end
		end

		local v6 = if p4 ~= nil then tostring(p4) else nil
		local v7 = v5.hasPresentation and (value or "expanded") or nil
		local v8 = {
			viewer = p3 == "" and "unknown" or p3,
			groupId = v6 or "primary"
		}

		if v7 then
			v8.presentation = v7
		end

		local v9 = string.gsub(v5.configKey, "{(%a+)}", v8)
		return {
			page = p2,
			surfaceKey = v5.surfaceKey,
			configKey = v9,
			url = v5.buildUrl({ groupId = v6 }),
			groupId = v6,
			presentation = v7
		}
	end,
	isValidGroupId = function(p2): boolean
		return p2 ~= nil and string.match(tostring(p2), "^[1-9]%d*$") ~= nil
	end,
	pages = frozen
})
