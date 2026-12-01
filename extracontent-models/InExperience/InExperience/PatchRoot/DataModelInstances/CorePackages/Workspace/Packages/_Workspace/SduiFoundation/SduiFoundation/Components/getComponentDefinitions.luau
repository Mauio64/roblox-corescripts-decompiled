local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local parent = SduiFoundation.Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType

local FFlagSduiFoundationFloatingBanner = require(SduiFoundation.Flags.FFlagSduiFoundationFloatingBanner)
local FFlagSduiFoundationRating = require(SduiFoundation.Flags.FFlagSduiFoundationRating)
local FFlagSduiFoundationStatusBadge = require(SduiFoundation.Flags.FFlagSduiFoundationStatusBadge)
local FFlagSduiFoundationStatusIndicator = require(SduiFoundation.Flags.FFlagSduiFoundationStatusIndicator)

local function getComponentDefinitions()
	return {
		[SduiComponentType.FloatingBanner] = FFlagSduiFoundationFloatingBanner and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiFloatingBanner)
			end
		} or nil,
		[SduiComponentType.Rating] = FFlagSduiFoundationRating and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiRating)
			end
		} or nil,
		[SduiComponentType.StatusBadge] = FFlagSduiFoundationStatusBadge and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiStatusBadge)
			end
		} or nil,
		[SduiComponentType.StatusIndicator] = FFlagSduiFoundationStatusIndicator and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiStatusIndicator)
			end
		} or nil
	}
end

return getComponentDefinitions
