local Rodux = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Rodux")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/Games")
local ItemDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/ItemDetails")
local module4 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/BundleDetails")
local module5 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/AssetDetails")
local myRoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/myRoduxNetworking")
local module7 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/Profiles")

return function()
	return Rodux.combineReducers({
		Games = module2.installReducer(),
		ItemAssets = ItemDetails,
		BundleDetails = module4,
		AssetDetails = module5,
		NetworkStatus = myRoduxNetworking.installReducer(),
		Profiles = module7
	})
end
