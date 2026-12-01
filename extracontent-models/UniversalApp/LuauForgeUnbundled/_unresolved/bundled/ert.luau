return {
	installReducer = require("@luauforge/bundled/eru"),
	RODUX_KEY = require("@luauforge/bundled/erz"),
	AddFriendsSelector = require("@game/CorePackages/Workspace/Packages/_Index/ProfileShareLinks/ProfileShareLinks/Common/getDeepValue"),
	Actions = { ContactImporterWarningSeen = require("@luauforge/bundled/erQ") },
	contactImporterWarning = require("@luauforge/bundled/erR"),
	IsUserFollowing = require("@luauforge/bundled/erN"),
	RequestsFromOriginSourceType = require("@game/CorePackages/Packages/_Index/RoduxFriends/RoduxFriends/Reducers/Friends/requests/originSourceType"),
	RoduxAnalytics = require("@luauforge/bundled/erG"),
	RoduxFriends = require("@luauforge/bundled/erE"),
	RoduxGames = require("@luauforge/bundled/erC"),
	RoduxPresence = require("@luauforge/bundled/erU"),
	RoduxUsers = require("@luauforge/bundled/erV"),
	Networking = {
		FriendsNetworking = require("@luauforge/bundled/erL"),
		myRoduxNetworking = require("@luauforge/bundled/erw")
	}
}
