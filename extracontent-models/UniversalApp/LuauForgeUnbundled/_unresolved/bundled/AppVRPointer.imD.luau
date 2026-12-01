local CorePackages = game:GetService("CorePackages")

local UIBlox = require(CorePackages.Packages.UIBlox)
local module = require("@luauforge/bundled/eoF")
local pointerOverlay = UIBlox.Core.VR.PointerOverlay
local vrControllerModel = require("@luauforge/bundled/imE").VRControllerModel
local laserPointer = require("@luauforge/bundled/imE").LaserPointer
local useIsFPSAtTarget = require("@luauforge/bundled/imF").useIsFPSAtTarget

local function AppVRPointer()
	if useIsFPSAtTarget() then
		return (module.createElement(pointerOverlay, {
			LaserPointer = laserPointer,
			VRControllerModel = vrControllerModel
		}))
	end

	return nil
end

return AppVRPointer
