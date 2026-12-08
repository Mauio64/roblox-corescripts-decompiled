local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local Dash = require(parent.Dash)
require(parent.SocialLuaAnalytics)

local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local EventNames = require(script.Parent.EventNames)

local frozen = table.freeze({
	groupId = Dash.identity,
	sessionId = Dash.identity,
	locationTab = Dash.identity,
	pageRoute = Dash.identity,
	enterFrom = Dash.identity,
	clickTargetId = Dash.identity
})

local function groupHomepageClick(clickTargetType: string) -- 4 equivalent calls inferred from this helper
	return {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = clickTargetType },
		formatRulesForAdditionalInfo = frozen
	}
end

local v = { pageRoute = true, groupId = true, locationTab = true, sessionId = true }

local function sessionFields(items)
	local clone = table.clone(v)

	for _, item in items do
		clone[item] = true
	end

	return clone
end

local EventStreamActionList = {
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
	[EventNames.GroupHeaderJoinClicked] = groupHomepageClick("joinGroup"), -- inferred equivalent call
	[EventNames.GroupHeaderDetailsExpanded] = groupHomepageClick("expandDetails"), -- inferred equivalent call
	[EventNames.GroupHeaderOverflowMenuOpened] = groupHomepageClick("overflowMenu"), -- inferred equivalent call
	[EventNames.GroupHeaderOverflowMenuItemClicked] = groupHomepageClick("overflowMenuItem") -- inferred equivalent call
}
local CommunitySessionStart = EventNames.CommunitySessionStart
local v2 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntySessionStart",
	formatRulesForAdditionalInfo = 0
}
local clone = table.clone(v)

for _, v3 in { "enterFrom" } do
	clone[v3] = true
end

v2.formatRulesForAdditionalInfo = clone
EventStreamActionList[CommunitySessionStart] = v2

local CommunitySessionEnd = EventNames.CommunitySessionEnd
local v3 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntySessionEnd",
	formatRulesForAdditionalInfo = 0
}
local clone2 = table.clone(v)

for _, v4 in { "sessionDuration" } do
	clone2[v4] = true
end

v3.formatRulesForAdditionalInfo = clone2
EventStreamActionList[CommunitySessionEnd] = v3

local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
local v4 = {
	context = GroupsRoutes.GroupOverviewPane,
	eventType = "cmntyActivityTimeSlice",
	formatRulesForAdditionalInfo = 0
}
local clone3 = table.clone(v)

for _, v5 in { "sequenceNumber", "timeSinceLastAction" } do
	clone3[v5] = true
end

v4.formatRulesForAdditionalInfo = clone3
EventStreamActionList[CommunityActivityTimeSlice] = v4

EventStreamActionList[EventNames.CommunitySidebarPageExposure] = {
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

EventStreamActionList[EventNames.CommunitySidebarSessionStart] = {
	context = "communitySidebar",
	eventType = "cmntySessionStart",
	additionalInfo = { groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = { sessionId = Dash.identity, enterFrom = Dash.identity }
}

EventStreamActionList[EventNames.CommunitySidebarSessionEnd] = {
	context = "communitySidebar",
	eventType = "cmntySessionEnd",
	additionalInfo = { groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = { sessionId = Dash.identity, sessionDuration = Dash.identity }
}

EventStreamActionList[EventNames.CommunitySidebarEntrypointExposure] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointExposure",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		entrypointImpressionId = Dash.identity,
		sessionId = Dash.identity
	}
}

EventStreamActionList[EventNames.CommunitySidebarEntrypointClick] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointClick",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		entrypointImpressionId = Dash.identity,
		sessionId = Dash.identity
	}
}

EventStreamActionList[EventNames.CommunitySidebarSectionClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = { clickTargetType = "tab", locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = Dash.identity,
		clickTargetId = Dash.identity,
		sessionId = Dash.identity
	}
}

EventStreamActionList[EventNames.CommunitySidebarCategoryClicked] = {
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

EventStreamActionList[EventNames.CommunitySidebarSectionToggled] = {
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

EventStreamActionList[EventNames.CommunitySidebarExploreClicked] = {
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

EventStreamActionList[EventNames.CommunitySidebarSearchClicked] = {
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

EventStreamActionList[EventNames.CommunitySidebarCreateClicked] = {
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
return EventStreamActionList
