require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")

local history = nil

return {
	rowReturnSource = "row",
	rememberHistory = function(p2)
		history = p2
	end,
	getHistory = function()
		return history
	end,
	forgetHistory = function()
		history = nil
	end
}
