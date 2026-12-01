local analytics = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon").Analytics
local eventNames = analytics.EventNames

local function logMomentsTimeLimitShown(p2)
	local v5 = p2 == 0 and "moments_off" or "time_up"
	analytics.fireAnalyticsEvent(eventNames.MomentsTimeLimitShown, {
		limitState = v5,
		limitMinutes = tostring((math.floor(p2 / 60)))
	})

	analytics.reportMomentsTimeLimitShown(v5)
end

return logMomentsTimeLimitShown
