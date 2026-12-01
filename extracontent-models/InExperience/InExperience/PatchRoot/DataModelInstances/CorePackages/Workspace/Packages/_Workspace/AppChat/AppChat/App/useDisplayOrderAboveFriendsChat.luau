local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local useIsChatBesideSideSheet = require(AppChat.App.useIsChatBesideSideSheet)

local function useDisplayOrderAboveFriendsChat()
	if not useIsChatBesideSideSheet() then
		return nil
	end

	local Constants = require(parent.InExperienceSideSheetStore.Constants)
	return Constants.FriendsChatOverlayDisplayOrder
end

return useDisplayOrderAboveFriendsChat
