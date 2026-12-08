local Groups = script:FindFirstAncestor("Groups")
local GroupPageFrameContext = require(Groups.Contexts.GroupPageFrameContext)
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local constants = require(Groups.Common.constants)

local createGroupAboutStore = require(Groups.Stores.createGroupAboutStore)
return table.freeze({
	FrameContext = GroupPageFrameContext,
	aboutStore = createGroupAboutStore(),
	EventNames = require(Groups.Analytics.EventNames),
	contentMaxWidth = constants.COMMUNITY_CONTENT_MAX_WIDTH,
	verificationModalRoute = GroupsRoutes.CommunityVerificationModal
})
