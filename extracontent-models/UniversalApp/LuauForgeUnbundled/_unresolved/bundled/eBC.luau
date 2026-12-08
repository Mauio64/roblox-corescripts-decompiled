return {
	installReducer = require("@luauforge/bundled/eBD"),
	RODUX_KEY = require("@luauforge/bundled/eBI"),
	AddFriendsSelector = require("@game/CorePackages/Workspace/Packages/_Index/ProfileShareLinks/ProfileShareLinks/Common/getDeepValue"),
	IsUserFollowing = require("@luauforge/bundled/eBW"),
	RequestsFromOriginSourceType = require("@game/CorePackages/Packages/_Index/RoduxFriends/RoduxFriends/Reducers/Friends/requests/originSourceType"),
	RoduxAnalytics = require("@luauforge/bundled/eBP"),
	RoduxFriends = require("@luauforge/bundled/eBN"),
	RoduxGames = require("@luauforge/bundled/eBL"),
	Networking = {
		FriendsNetworking = require("@luauforge/bundled/eBU"),
		myRoduxNetworking = require("@luauforge/bundled/eBF")
	}
}
