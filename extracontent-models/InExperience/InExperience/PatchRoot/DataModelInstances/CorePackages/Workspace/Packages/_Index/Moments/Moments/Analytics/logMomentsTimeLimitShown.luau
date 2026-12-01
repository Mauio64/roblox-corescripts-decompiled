local parent = script:FindFirstAncestor("Moments").Parent

local MomentsCommon = require(parent.MomentsCommon)

local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames

local function logMomentsTimeLimitShown(p: number)
	local limitState = p == 0 and "moments_off" or "time_up"
	Analytics.fireAnalyticsEvent(EventNames.MomentsTimeLimitShown, {
		limitState = limitState,
		limitMinutes = tostring((math.floor(p / 60)))
	})

	Analytics.reportMomentsTimeLimitShown(limitState)
end

return logMomentsTimeLimitShown
