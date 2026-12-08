local GetMessageReactionsViewModelStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsViewModelStore")

local function getViewerEmoteId(p2)
	for k, v5 in GetMessageReactionsViewModelStore(false).getDisplayReactions(p2)(false) do
		if v5.has_user_reacted then
			return v5.emote_id
		end
	end

	return nil
end

return getViewerEmoteId
