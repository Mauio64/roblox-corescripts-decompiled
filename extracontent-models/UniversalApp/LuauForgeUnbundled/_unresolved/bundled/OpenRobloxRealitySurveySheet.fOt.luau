local module = require("@luauforge/bundled/fOu")
local centralOverlayType = require("@luauforge/bundled/fOv").CentralOverlayType

require("@luauforge/bundled/fOs")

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
