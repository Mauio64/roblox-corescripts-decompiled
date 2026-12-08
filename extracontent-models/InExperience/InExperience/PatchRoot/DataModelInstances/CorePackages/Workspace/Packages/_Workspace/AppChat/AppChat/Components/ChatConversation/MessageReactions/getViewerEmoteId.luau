local AppChat = script:FindFirstAncestor("AppChat")

local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)

local function getViewerEmoteId(p: string)
	for _, v in GetMessageReactionsViewModelStore(false).getDisplayReactions(p)(false) do
		if v.has_user_reacted then
			return v.emote_id
		end
	end

	return nil
end

return getViewerEmoteId
