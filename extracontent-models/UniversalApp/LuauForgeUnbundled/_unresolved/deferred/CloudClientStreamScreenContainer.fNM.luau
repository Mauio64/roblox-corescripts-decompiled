require("@luauforge/deferred/fNN")
local module = require("@luauforge/deferred/fNO")
local overlayScreen = require("@luauforge/deferred/fNP").OverlayScreen
local useDeviceType = require("@luauforge/deferred/fOb").useDeviceType

local fFlagUseUIOverlayForCloudPlay = require("@luauforge/deferred/fOc").FFlagUseUIOverlayForCloudPlay
local module2 = require("@luauforge/deferred/fOd")
local module3 = require("@luauforge/deferred/fOg")

local function DeviceOverlayScreen()
	local v5 = useDeviceType()

	return module.createElement(overlayScreen, { device = v5 })
end

local function CloudClientStreamScreenContainer()
	local v5 = module3()
	local element = module.createElement(module2, v5)

	if fFlagUseUIOverlayForCloudPlay then
		return module.createElement(module.Fragment, {}, {
			CloudClientStreamScreen = element,
			OverlayScreen = module.createElement(DeviceOverlayScreen)
		})
	end

	return element
end

return CloudClientStreamScreenContainer
