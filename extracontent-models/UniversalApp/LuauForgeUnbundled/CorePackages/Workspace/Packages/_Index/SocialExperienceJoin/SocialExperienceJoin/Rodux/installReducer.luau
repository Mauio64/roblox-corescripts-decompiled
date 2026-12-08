local Rodux = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialExperienceJoin/Rodux")
local myRoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Index/SocialExperienceJoin/SocialExperienceJoin/Networking/myRoduxNetworking")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/SocialExperienceJoin/SocialExperienceJoin/Rodux/Games")

return function()
	return Rodux.combineReducers({
		NetworkStatus = myRoduxNetworking.installReducer(),
		Games = module3.installReducer()
	})
end
