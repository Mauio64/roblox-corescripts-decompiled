local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactionsUserList")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local GetEmojiSetsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetEmojiSetsStore")
local GetMessageReactionsViewModelStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsViewModelStore")
local toSheetUserReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/toSheetUserReactions")

local function useSheetUserReactions(p2)
	local v5 = React.useMemo(function()
		local v6 = GetMessageReactionsViewModelStore(false)
		local displayReactions = v6.getDisplayReactions(p2)
		local reactionCounts = v6.getReactionCounts(p2)
		return Signals.createComputed(function(p3)
			local v7 = GetEmojiSetsStore(p3)
			return toSheetUserReactions(displayReactions(p3), reactionCounts(p3) or {}, function(p4)
				return v7.getReactionType(p4, p3)
			end)
		end)
	end, { p2 })

	return (SignalsReact.useSignalState(v5))
end

return useSheetUserReactions
