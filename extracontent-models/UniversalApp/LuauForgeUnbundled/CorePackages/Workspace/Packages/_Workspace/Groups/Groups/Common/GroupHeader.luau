local GroupPageFrameContext = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Contexts/GroupPageFrameContext")
local GroupsRoutes = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Navigation/GroupsRoutes")
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")

return table.freeze({
	FrameContext = GroupPageFrameContext,
	aboutStore = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Stores/createGroupAboutStore")(),
	EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Analytics/EventNames"),
	contentMaxWidth = constants.COMMUNITY_CONTENT_MAX_WIDTH,
	verificationModalRoute = GroupsRoutes.CommunityVerificationModal
})
