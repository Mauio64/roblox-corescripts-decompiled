local sduiComponentType = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiCoreSystem").SduiComponentType

local FFlagSduiFoundationFloatingBanner = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationFloatingBanner")
local FFlagSduiFoundationRating = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationRating")
local FFlagSduiFoundationStatusBadge = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationStatusBadge")
local FFlagSduiFoundationStatusIndicator = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationStatusIndicator")

local function getComponentDefinitions()
	return {
		[sduiComponentType.FloatingBanner] = FFlagSduiFoundationFloatingBanner and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiFloatingBanner")
			end
		} or nil,
		[sduiComponentType.Rating] = FFlagSduiFoundationRating and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiRating")
			end
		} or nil,
		[sduiComponentType.StatusBadge] = FFlagSduiFoundationStatusBadge and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiStatusBadge")
			end
		} or nil,
		[sduiComponentType.StatusIndicator] = FFlagSduiFoundationStatusIndicator and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiStatusIndicator")
			end
		} or nil
	}
end

return getComponentDefinitions
