local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)

local SetFriendStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/SetFriendStatus")

return Rodux.createReducer({}, {
	[SetFriendStatus.name] = function(p2, p3)
		local assetId = p3.assetId

		return Cryo.Dictionary.join(p2, { [assetId] = p3.isFavorited })
	end
})
