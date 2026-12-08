local BuildExperience = script:FindFirstAncestor("BuildExperience")

local v = game:DefineFastFlag("BuildExperiencePaywallBlockTelemetry", false)

if v then
	local SharedFlags = require(BuildExperience.Parent.SharedFlags)
	return SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
end

return v
