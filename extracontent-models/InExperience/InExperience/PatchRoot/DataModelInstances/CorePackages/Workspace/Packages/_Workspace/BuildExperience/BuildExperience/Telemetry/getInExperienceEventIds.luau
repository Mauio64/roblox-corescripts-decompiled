local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local BuildModeLaunch = require(parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local getCurrentExperienceProject = require(BuildExperience.utils.getCurrentExperienceProject)
require(script.Parent.sendBuildExperienceEvent)
local teamCreateUtils = require(parent.BuildExperiencePlaytestLaunch.teamCreateUtils)

local function getInExperienceEventIds()
	local currentExperienceProject = getCurrentExperienceProject()
	local resumeTarget = GetPlayButtonStore().getResumeTarget(false)
	local conversationId

	if resumeTarget ~= nil then
		conversationId = resumeTarget.sessionId
	end

	if resumeTarget == nil and currentExperienceProject.placeId ~= nil and teamCreateUtils.isViewer() then
		conversationId = BuildModeLaunch:getChatSessionId(currentExperienceProject.placeId)
	end

	return {
		universeId = currentExperienceProject.universeId,
		placeId = currentExperienceProject.placeId,
		conversationId = conversationId
	}
end

return getInExperienceEventIds
