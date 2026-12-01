local BuildModeLaunch = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperiencePlaytestLaunch/BuildModeLaunch")
local GetPlayButtonStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetPlayButtonStore")
local getCurrentExperienceProject = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getCurrentExperienceProject")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local teamCreateUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperiencePlaytestLaunch/teamCreateUtils")

local function getInExperienceEventIds()
	local v5 = getCurrentExperienceProject()
	local resumeTarget = GetPlayButtonStore().getResumeTarget(false)
	local v6 = if resumeTarget ~= nil then resumeTarget.sessionId else nil

	if resumeTarget == nil and v5.placeId ~= nil and teamCreateUtils.isViewer() then
		v6 = BuildModeLaunch:getChatSessionId(v5.placeId)
	end

	return { universeId = v5.universeId, placeId = v5.placeId, conversationId = v6 }
end

return getInExperienceEventIds
