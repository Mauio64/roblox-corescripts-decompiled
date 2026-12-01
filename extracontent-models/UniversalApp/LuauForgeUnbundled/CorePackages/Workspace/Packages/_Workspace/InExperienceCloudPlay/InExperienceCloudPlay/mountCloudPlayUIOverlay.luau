local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")

local module = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/Foundation")
local localization = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceLocales").Localization
local localizationProvider = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/Localization").LocalizationProvider
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/ReactRoblox")
local TransientUIOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/TransientUIOverlay")
local module5 = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/Components/RestyleTimeLimitSnackbar")
local showUnsuccessfulJoinSnackbar = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/showUnsuccessfulJoinSnackbar")

local defineFastInt = game:DefineFastInt("CloudPlayUIOverlayDisplayOrder", 6)

local function mountCloudPlayUIOverlay()
	local inExperienceCloudPlay = Instance.new("Folder")
	inExperienceCloudPlay.Name = "InExperienceCloudPlay"
	inExperienceCloudPlay.Parent = CoreGui

	local v5 = localization.new(LocalizationService.RobloxLocaleId)
	local root = ReactRoblox.createRoot(inExperienceCloudPlay)
	root:render(React.createElement(localizationProvider, { localization = v5 }, {
		Foundation = React.createElement(
			module.FoundationProvider,
			{ colorMode = module.Enums.ColorMode.Dark },
			{
				OverlayScreen = React.createElement(TransientUIOverlay.OverlayScreen, {
					displayOrder = defineFastInt
				}),
				RestyleTimeLimitSnackbar = React.createElement(module5)
			}
		)
	}))

	showUnsuccessfulJoinSnackbar(v5)

	return root
end

return mountCloudPlayUIOverlay
