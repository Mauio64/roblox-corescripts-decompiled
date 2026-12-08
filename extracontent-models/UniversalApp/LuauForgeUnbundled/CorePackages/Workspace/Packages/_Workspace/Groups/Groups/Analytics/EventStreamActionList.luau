local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Dash")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SocialLuaAnalytics")

local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/EventNames")

local frozen = table.freeze({
	groupId = Dash.identity,
	sessionId = Dash.identity,
	locationTab = Dash.identity,
	pageRoute = Dash.identity,
	enterFrom = Dash.identity,
	clickTargetId = Dash.identity
})

local function groupHomepageClick(p2)
	return {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = p2 },
		formatRulesForAdditionalInfo = frozen
	}
end

local v5 = { pageRoute = true, groupId = true, locationTab = true, sessionId = true }

local function sessionFields(items)
	local clone = table.clone(v5)

	for k, item in items do
		clone[item] = true
	end

	return clone
end

local v6 = {
	[EventNames.GroupsListCreateGroupClicked] = {
		context = "myGroups",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "createGroup" }
	},
	[EventNames.GroupsListPageExposure] = {
		context = "myGroups",
		eventType = "groupPageExposureEvent",
		additionalInfo = { exposureType = "myGroups" }
	},
	[EventNames.GroupHeaderJoinClicked] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "joinGroup" },
		formatRulesForAdditionalInfo = frozen
	},
	[EventNames.GroupHeaderDetailsExpanded] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "expandDetails" },
		formatRulesForAdditionalInfo = frozen
	},
	[EventNames.GroupHeaderOverflowMenuOpened] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "overflowMenu" },
		formatRulesForAdditionalInfo = frozen
	},
	[EventNames.GroupHeaderOverflowMenuItemClicked] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "overflowMenuItem" },
		formatRulesForAdditionalInfo = frozen
	}
}
local communitySessionStart = EventNames.CommunitySessionStart
local v7 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntySessionStart",
	formatRulesForAdditionalInfo = 0
}
local clone = table.clone(v5)

for k, v8 in { "enterFrom" } do
	clone[v8] = true
end

v7.formatRulesForAdditionalInfo = clone
v6[communitySessionStart] = v7

local communitySessionEnd = EventNames.CommunitySessionEnd
local v8 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntySessionEnd",
	formatRulesForAdditionalInfo = 0
}
local clone2 = table.clone(v5)

for k, v9 in { "sessionDuration" } do
	clone2[v9] = true
end

v8.formatRulesForAdditionalInfo = clone2
v6[communitySessionEnd] = v8

local communityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
local v9 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntyActivityTimeSlice",
	formatRulesForAdditionalInfo = 0
}
local clone3 = table.clone(v5)

for k, v10 in { "sequenceNumber", "timeSinceLastAction" } do
	clone3[v10] = true
end

v9.formatRulesForAdditionalInfo = clone3
v6[communityActivityTimeSlice] = v9

v6[EventNames.CommunitySidebarPageExposure] = {
	context = "communitySidebar",
	eventType = "groupPageExposureEvent",
	additionalInfo = {
		exposureType = "communitySidebar",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = Dash.identity }
}

v6[EventNames.CommunitySidebarSessionStart] = {
	context = "communitySidebar",
	eventType = "cmntySessionStart",
	additionalInfo = { groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		sessionId = Dash.identity,
		enterFrom = Dash.identity
	}
}

v6[EventNames.CommunitySidebarSessionEnd] = {
	context = "communitySidebar",
	eventType = "cmntySessionEnd",
	additionalInfo = { groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		sessionId = Dash.identity,
		sessionDuration = Dash.identity
	}
}

v6[EventNames.CommunitySidebarEntrypointExposure] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointExposure",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		entrypointImpressionId = Dash.identity,
		sessionId = Dash.identity
	}
}

v6[EventNames.CommunitySidebarEntrypointClick] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointClick",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		entrypointImpressionId = Dash.identity,
		sessionId = Dash.identity
	}
}

v6[EventNames.CommunitySidebarSectionClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "tab",
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		clickTargetId = Dash.identity,
		sessionId = Dash.identity
	}
}

v6[EventNames.CommunitySidebarCategoryClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "changeCategory",
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		clickTargetId = Dash.identity,
		sessionId = Dash.identity
	}
}

v6[EventNames.CommunitySidebarSectionToggled] = {
	context = "communitySidebar",
	eventType = "cmntySidebarSectionToggled",
	additionalInfo = { locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		section = Dash.identity,
		expanded = Dash.identity,
		sessionId = Dash.identity
	}
}

v6[EventNames.CommunitySidebarExploreClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "explore",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = Dash.identity }
}

v6[EventNames.CommunitySidebarSearchClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "search",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = Dash.identity }
}

v6[EventNames.CommunitySidebarCreateClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "createGroup",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = Dash.identity }
}
return v6
