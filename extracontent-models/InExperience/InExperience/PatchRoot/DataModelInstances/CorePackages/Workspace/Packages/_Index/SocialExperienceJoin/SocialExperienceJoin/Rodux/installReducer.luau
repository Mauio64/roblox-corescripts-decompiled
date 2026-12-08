local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local parent = SocialExperienceJoin.Parent
local Rodux = require(parent.Rodux)
local myRoduxNetworking = require(SocialExperienceJoin.Networking.myRoduxNetworking)
local Games = require(SocialExperienceJoin.Rodux.Games)

return function()
	return Rodux.combineReducers({
		NetworkStatus = myRoduxNetworking.installReducer(),
		Games = Games.installReducer()
	})
end
