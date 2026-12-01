local useIsChatBesideSideSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/App/useIsChatBesideSideSheet")

local function useDisplayOrderAboveFriendsChat()
	if useIsChatBesideSideSheet() then
		return require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InExperienceSideSheetStore/Constants").FriendsChatOverlayDisplayOrder
	end

	return nil
end

return useDisplayOrderAboveFriendsChat
