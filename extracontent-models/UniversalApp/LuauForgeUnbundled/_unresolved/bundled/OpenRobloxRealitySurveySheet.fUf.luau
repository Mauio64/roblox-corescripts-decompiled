local module = require("@luauforge/bundled/fUg")
local centralOverlayType = require("@luauforge/bundled/fUh").CentralOverlayType

require("@luauforge/bundled/fUe")

local setCentralOverlay = module.Actions.SetCentralOverlay
local closeCentralOverlay = module.Thunks.CloseCentralOverlay

local function OpenRobloxRealitySurveySheet(p2, p3)
	return function(object)
		object:dispatch(setCentralOverlay(centralOverlayType.RobloxRealitySurveySheet, {
			endReason = p2,
			context = p3,
			onClose = function()
				object:dispatch(closeCentralOverlay())
			end
		}))
	end
end

return OpenRobloxRealitySurveySheet
