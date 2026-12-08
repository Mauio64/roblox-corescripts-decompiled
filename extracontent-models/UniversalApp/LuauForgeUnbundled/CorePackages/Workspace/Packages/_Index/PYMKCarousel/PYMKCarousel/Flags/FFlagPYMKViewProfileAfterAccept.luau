local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags")

return game:DefineFastFlag("PYMKViewProfileAfterAccept", false)
	and (SharedFlags.FFlagUserListCtaIntegrationEnabled or SharedFlags.FFlagFriendsPageViewBtnEnabled)
