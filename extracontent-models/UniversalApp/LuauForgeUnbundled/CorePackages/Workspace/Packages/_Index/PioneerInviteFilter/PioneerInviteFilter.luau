local PioneerInviteFilter = require("@game/CorePackages/Workspace/Packages/_Index/PioneerInviteFilter/PioneerInviteFilter/PioneerInviteFilter")

return {
	isActive = PioneerInviteFilter.isActive,
	isForCurrentGame = PioneerInviteFilter.isForCurrentGame,
	isShareLinkForCurrentGame = PioneerInviteFilter.isShareLinkForCurrentGame
}
