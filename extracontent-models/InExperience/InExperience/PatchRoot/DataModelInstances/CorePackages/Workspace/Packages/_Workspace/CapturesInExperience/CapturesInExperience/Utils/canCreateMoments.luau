local parent = script.Parent.Parent.Parent

local MomentsCommon = require(parent.MomentsCommon)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities

local engineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

local function canCreateMoments()
	return engineFeature and GetMomentsCapabilities(false).getCanCreateMoments(false)
end

return canCreateMoments
