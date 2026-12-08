local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local Rodux = require(parent.Rodux)
local Games = require(ProfilePlatform.Rodux.Games)
local ItemDetails = require(ProfilePlatform.Rodux.ItemDetails)
local BundleDetails = require(ProfilePlatform.Rodux.BundleDetails)
local AssetDetails = require(ProfilePlatform.Rodux.AssetDetails)
local myRoduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)
local Profiles = require(ProfilePlatform.Rodux.Profiles)

return function()
	return Rodux.combineReducers({
		Games = Games.installReducer(),
		ItemAssets = ItemDetails,
		BundleDetails = BundleDetails,
		AssetDetails = AssetDetails,
		NetworkStatus = myRoduxNetworking.installReducer(),
		Profiles = Profiles
	})
end
