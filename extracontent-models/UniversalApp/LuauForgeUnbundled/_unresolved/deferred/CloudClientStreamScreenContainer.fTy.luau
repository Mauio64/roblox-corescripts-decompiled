require("@luauforge/deferred/fTz")
local module = require("@luauforge/deferred/fTA")
local overlayScreen = require("@luauforge/deferred/fTB").OverlayScreen
local useDeviceType = require("@luauforge/deferred/fTN").useDeviceType

local fFlagUseUIOverlayForCloudPlay = require("@luauforge/deferred/fTO").FFlagUseUIOverlayForCloudPlay
local module2 = require("@luauforge/deferred/fTP")
local module3 = require("@luauforge/deferred/fTS")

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
