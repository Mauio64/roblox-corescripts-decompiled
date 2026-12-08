local v5 = nil

return {
	register = function(p2)
		v5 = p2
		return function()
			if v5 == p2 then
				v5 = nil
			end
		end
	end,
	confirm = function(p2, p3)
		(v5 or require("@game/CorePackages/Workspace/Packages/_Workspace/AccountSettingsEntryPoints/AccountSettingsEntryPoints/LeaveRobloxDialogPresenter").show)(p2, p3)
	end
}
