local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local v = require(BuildExperience.Flags.FFlagBuildExperienceChainOfThought)

if v then
	local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
	return CreatorAgentChat.FFlagBuildExperienceThoughtStatus
		and require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)
end

return v
