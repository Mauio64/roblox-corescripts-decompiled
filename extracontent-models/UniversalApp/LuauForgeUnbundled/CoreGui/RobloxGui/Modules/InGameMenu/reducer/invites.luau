local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)

local ReceivedUserInviteStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/ReceivedUserInviteStatus")

return Rodux.createReducer({}, {
	[ReceivedUserInviteStatus.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { [p3.searchUuid] = p3.searchType })
	end
})
