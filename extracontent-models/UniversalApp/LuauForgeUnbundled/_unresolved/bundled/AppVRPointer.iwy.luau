local CorePackages = game:GetService("CorePackages")

local UIBlox = require(CorePackages.Packages.UIBlox)
local module = require("@luauforge/bundled/eyP")
local pointerOverlay = UIBlox.Core.VR.PointerOverlay
local vrControllerModel = require("@luauforge/bundled/ims").VRControllerModel
local laserPointer = require("@luauforge/bundled/ims").LaserPointer
local useIsFPSAtTarget = require("@luauforge/bundled/iwz").useIsFPSAtTarget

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
