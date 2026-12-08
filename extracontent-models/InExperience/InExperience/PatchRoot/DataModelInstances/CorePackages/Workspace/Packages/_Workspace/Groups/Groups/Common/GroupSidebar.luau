local Groups = script:FindFirstAncestor("Groups")
local constants = require(Groups.Common.constants)
require(Groups.Stores.createGroupSidebarState)
local useGroupSidebarSection = require(Groups.Hooks.useGroupSidebarSection)

local v = {
	Context = require(Groups.Contexts.GroupSidebarContext),
	actions = require(Groups.Navigation.groupSidebarActions),
	destinations = require(Groups.Navigation.groupDestinations),
	useAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics),
	useSection = useGroupSidebarSection,
	listSize = constants.SIDEBAR_LIST_SIZE,
	foldSearchText = require(Groups.Common.foldSearchText),
	getEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier),
	isValidGroupId = 0
}

local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
v.isValidGroupId = getGroupSduiPageConfig.isValidGroupId
return table.freeze(v)
