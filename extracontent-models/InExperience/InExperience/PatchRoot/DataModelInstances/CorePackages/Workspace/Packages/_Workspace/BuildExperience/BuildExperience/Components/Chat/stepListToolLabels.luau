local BuildExperience = script:FindFirstAncestor("BuildExperience")

local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local v = {
	execute_luau = "Feature.Build.Label.ToolCodeRunning",
	manage_developer_product = "Feature.Build.Label.ToolDeveloperProductRunning",
	manage_game_pass = "Feature.Build.Label.ToolGamePassRunning",
	manage_subscription = "Feature.Build.Label.ToolSubscriptionRunning",
	manage_monetization = "Feature.Build.Label.ToolMonetizationRunning"
}

return {
	getRunningKey = function(p: string?)
		local chatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey(p, "in_progress")

		if chatToolActivityLocalizationKey == nil or p == nil then
			return chatToolActivityLocalizationKey
		end

		return v[p] or chatToolActivityLocalizationKey
	end
}
