local parent = script:FindFirstAncestor("FriendsChat").Parent

local NotificationModalsManager = require(parent.NotificationModalsManager)

local function showSuggestedUserToast(toastTitle: string, flag: boolean)
	if not flag then
		return
	end

	NotificationModalsManager.SetUIBloxToast({
		toastTitle = toastTitle,
		sequenceNumber = DateTime.now().UnixTimestampMillis
	})
end

return showSuggestedUserToast
