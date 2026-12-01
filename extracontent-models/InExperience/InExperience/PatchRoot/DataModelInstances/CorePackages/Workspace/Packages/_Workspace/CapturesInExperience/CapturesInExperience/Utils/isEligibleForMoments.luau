local parent = script.Parent.Parent
local parent2 = parent.Parent

require(parent.installReducer.MomentsEligibility)

local FFlagCapturesCarouselMomentsButton = require(parent.Flags.FFlagCapturesCarouselMomentsButton)

local MomentsCommon = require(parent2.MomentsCommon)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities

local engineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

local function isEligibleForMoments(p, p2: number?): boolean
	if not (engineFeature and GetMomentsCapabilities(false).getCanCreateMoments(false)) then
		return false
	end

	local v = FFlagCapturesCarouselMomentsButton and p2 or game.GameId
	return p.byUniverseId[v] == true
end

return isEligibleForMoments
