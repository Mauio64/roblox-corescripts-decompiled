local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

local v5 = {
	execute_luau = "Feature.Build.Label.ToolCodeRunning",
	manage_developer_product = "Feature.Build.Label.ToolDeveloperProductRunning",
	manage_game_pass = "Feature.Build.Label.ToolGamePassRunning",
	manage_subscription = "Feature.Build.Label.ToolSubscriptionRunning",
	manage_monetization = "Feature.Build.Label.ToolMonetizationRunning"
}

return {
	getRunningKey = function(p2)
		local chatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey(p2, "in_progress")

		if chatToolActivityLocalizationKey == nil or p2 == nil then
			return chatToolActivityLocalizationKey
		end

		return v5[p2] or chatToolActivityLocalizationKey
	end
}
