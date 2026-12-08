local parent = script:FindFirstAncestor("InExperienceSideSheet").Parent

local Constants = require(parent.InExperienceSideSheetStore.Constants)

return {
	TweenDuration = 0.35,
	MenuScreenMargin = 20,
	NominalSideSheetWidth = 320,
	MinMenuWidthBesideSideSheet = 200,
	SideSheetDisplayOrder = Constants.SideSheetDisplayOrder,
	WindowBesideSideSheetDisplayOrder = Constants.WindowBesideSideSheetDisplayOrder,
	PurchasePromptDisplayOrder = Constants.PurchasePromptDisplayOrder,
	PurchasePromptTooltipDisplayOrder = Constants.PurchasePromptTooltipDisplayOrder,
	IntegrationIds = Constants.IntegrationIds,
	LocalizationKeys = {
		QuitButton = "Feature.SettingsHub.Label.QuitButton",
		QuitConfirmation = "Feature.SettingsHub.Label.QuitConfirmation",
		LogoutButton = "Feature.SettingsHub.Label.LogoutButton",
		LogoutConfirmation = "Feature.SettingsHub.Label.LogoutConfirmation",
		Resume = "InGame.HelpMenu.Resume"
	},
	SessionActionButtonNames = { SwitchServer = "SwitchServerButton" },
	SideSheetLoadBehavior = { Startup = 0, AfterGameLoaded = 1, FirstOpen = 2 }
}
