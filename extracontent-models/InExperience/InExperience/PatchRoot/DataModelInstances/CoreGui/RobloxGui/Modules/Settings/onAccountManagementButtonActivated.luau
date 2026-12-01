local CorePackages = game:GetService("CorePackages")

local AccountSettingsEntryPoints = require(CorePackages.Workspace.Packages.AccountSettingsEntryPoints)

return function(callback, p)
	(p and p.openAccountSettings or AccountSettingsEntryPoints.openAccountSettings)(
		AccountSettingsEntryPoints.Page.AccountDataDeactivationAndDeletion,
		{ surfaceKey = "InExperienceSettings" }
	)

	if callback then
		callback("account_management", "", "pressed")
	end
end
