local parent = script.Parent.Parent

local canCreateMoments = require(parent.Utils.canCreateMoments)
local Constants = require(parent.Constants)
local isEligibleForMoments = require(parent.Utils.isEligibleForMoments)
local logCaptureEndLayerExposure = require(parent.Utils.logCaptureEndLayerExposure)
local WaitForMomentsEligibility = require(parent.Thunks.WaitForMomentsEligibility)

return function(p: number?)
	return function(object)
		if not canCreateMoments() then
			return
		end

		task.spawn(function()
			if
				object:dispatch(WaitForMomentsEligibility(game.GameId, Constants.MomentsEligibilityTimeout, p))
				and isEligibleForMoments(object:getState()[Constants.RoduxKey].MomentsEligibility)
			then
				logCaptureEndLayerExposure()
			end
		end)
	end
end
