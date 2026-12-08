local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)

local images = UIBlox.App.ImageSet.Images
local utilityActionIcon = UIBlox.App.Button.UtilityActionIcon

local fFlagEnableHeaderBarButtonsUpdate = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableHeaderBarButtonsUpdate

local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local function InventorySearchButton(p2)
	local v5 = useNavigation()

	local v6 = React.useCallback(function()
		v5.navigate(avatarScreen.InventorySearchLanding)
	end, { v5 })

	if fFlagEnableHeaderBarButtonsUpdate then
		return React.createElement(Foundation.IconButton, {
			isCircular = true,
			icon = Foundation.Enums.IconName.MagnifyingGlass,
			onActivated = v6,
			ref = p2.buttonRef,
			testId = "--topbar-button-inventory-search"
		})
	end

	return React.createElement(utilityActionIcon, {
		icon = images["icons/common/search"],
		onActivated = v6,
		ref = p2.buttonRef
	})
end

return InventorySearchButton
