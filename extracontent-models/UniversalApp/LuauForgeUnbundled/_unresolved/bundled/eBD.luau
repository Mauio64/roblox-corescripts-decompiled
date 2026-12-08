local Rodux = require("@game/CorePackages/Workspace/Packages/Rodux")

return function()
	return Rodux.combineReducers({
		NetworkStatus = require("@luauforge/bundled/eBF").installReducer(),
		Games = require("@luauforge/bundled/eBL").installReducer(),
		Friends = require("@luauforge/bundled/eBN").installReducer(),
		Analytics = require("@luauforge/bundled/eBP").installReducer(),
		RequestsFromOriginSourceType = require("@game/CorePackages/Packages/_Index/RoduxFriends/RoduxFriends/Reducers/Friends/requests/originSourceType"),
		IsUserFollowing = require("@luauforge/bundled/eBW")
	})
end
