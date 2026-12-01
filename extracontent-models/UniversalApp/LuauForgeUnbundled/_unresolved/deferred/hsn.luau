local CorePackages = game:GetService("CorePackages")

local RoactNavigation = require(CorePackages.Packages.RoactNavigation)

local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module = require("@luauforge/deferred/hso")
return require("@luauforge/deferred/gXn")({
	{
		[avatarScreen.LayeredClothingSort] = { screen = module }
	}
}, {
	defaultNavigationOptions = {
		overlayEnabled = true,
		overlayTransparency = 1,
		absorbInput = false
	},
	mode = RoactNavigation.StackPresentationStyle.Default
})
