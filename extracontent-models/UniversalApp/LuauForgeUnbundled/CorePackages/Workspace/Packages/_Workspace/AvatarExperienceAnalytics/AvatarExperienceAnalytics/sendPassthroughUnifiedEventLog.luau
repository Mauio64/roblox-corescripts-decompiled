local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/Cryo")
local mutedError = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/Loggers").mutedError
local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface
local FFlagAXInExperienceNotificationsPassthrough = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/FFlagAXInExperienceNotificationsPassthrough")
local UnifiedEventTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Generated/UnifiedEventTypes")
local sendUnifiedEventLog = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/sendUnifiedEventLog")
local sendUnifiedEventLogForInstance = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/sendUnifiedEventLogForInstance")

local fFlagAXUnifiedEventStrictPayloads = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceFlags").FFlagAXUnifiedEventStrictPayloads

local function toUnifiedEventFields(p2)
	return p2
end

local function reportIfNotPassthrough(p2, p3)
	local v5

	if p3.surface == unifiedLoggingSurface.IN_EXPERIENCE_NOTIFICATIONS and not FFlagAXInExperienceNotificationsPassthrough then
		v5 = false
	else
		v5 = UnifiedEventTypes.PassthroughSurfaces[p3.surface]
	end

	if not v5 then
		mutedError(p2 .. ": surface is not on the passthrough route", {
			surface = tostring(p3.surface)
		})
	end
end

return {
	send = function(p2, p3, options)
		if fFlagAXUnifiedEventStrictPayloads then
			options = Cryo.Dictionary.join(options or {}, {
				skipConformanceCheck = true
			})
		end

		sendUnifiedEventLog(p2, p3, options)
		reportIfNotPassthrough("sendPassthroughUnifiedEventLog", p2)
	end,
	sendForInstance = function(p2, p3, options)
		if fFlagAXUnifiedEventStrictPayloads then
			options = Cryo.Dictionary.join(options or {}, {
				skipConformanceCheck = true
			})
		end

		sendUnifiedEventLogForInstance(p2, p3, options)
		reportIfNotPassthrough("sendPassthroughUnifiedEventLogForInstance", p3)
	end
}
