local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local navigateDownToAvatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Thunks.NavigateDownToAvatarScreen
local fFlagAXFixPurchaseSurfaceLogging = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXFixPurchaseSurfaceLogging

return function(p2, p3, p4, p5, p6, p7)
	return function(object)
		local v5 = p3 .. p2
		local v6 = {
			itemId = p2,
			itemType = p3,
			mountAsFullView = true,
			mountAnimation = p7 ~= nil and p7,
			fromProfile = not fFlagAXFixPurchaseSurfaceLogging or p5,
			fromSurface = if fFlagAXFixPurchaseSurfaceLogging then p6 else nil,
			itemDetailsPeekViewRefs = {}
		}

		object:dispatch(navigateDownToAvatarScreen(avatarScreen.ItemDetails, v5, v6))
	end
end
