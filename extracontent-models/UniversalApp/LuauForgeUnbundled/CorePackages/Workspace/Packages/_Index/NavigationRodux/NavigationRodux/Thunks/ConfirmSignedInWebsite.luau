local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/NavigationRodux/CentralOverlay")
local centralOverlayType = require("@game/CorePackages/Workspace/Packages/_Workspace/NavigationRodux/RobloxAppEnums").CentralOverlayType

return function(callback)
	return function(object)
		object:dispatch(CentralOverlay.Actions.SetCentralOverlay(centralOverlayType.LeaveRobloxAlert, {
			bodyTextKey = "Feature.GameDetails.Message.RobloxWebsiteSignedInWarning",
			continueFunc = function()
				object:dispatch(CentralOverlay.Thunks.CloseCentralOverlay())
				callback()
			end
		}))
	end
end
