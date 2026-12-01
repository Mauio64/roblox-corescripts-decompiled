local Rodux = require("@game/CorePackages/Workspace/Packages/Rodux")

return function()
	return Rodux.combineReducers({
		NetworkStatus = require("@luauforge/bundled/erw").installReducer(),
		Games = require("@luauforge/bundled/erC").installReducer(),
		Friends = require("@luauforge/bundled/erE").installReducer(),
		Analytics = require("@luauforge/bundled/erG").installReducer(),
		RequestsFromOriginSourceType = require("@game/CorePackages/Packages/_Index/RoduxFriends/RoduxFriends/Reducers/Friends/requests/originSourceType"),
		IsUserFollowing = require("@luauforge/bundled/erN")
	})
end
