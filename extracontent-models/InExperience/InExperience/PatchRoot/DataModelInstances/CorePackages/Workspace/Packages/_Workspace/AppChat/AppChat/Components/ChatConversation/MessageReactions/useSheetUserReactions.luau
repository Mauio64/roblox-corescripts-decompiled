local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)
require(parent.ReactionsUserList)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local toSheetUserReactions = require(script.Parent.toSheetUserReactions)

local function useSheetUserReactions(p: string)
	local v = React.useMemo(function()
		local messageReactionsViewModelStore = GetMessageReactionsViewModelStore(false)
		local displayReactions = messageReactionsViewModelStore.getDisplayReactions(p)
		local reactionCounts = messageReactionsViewModelStore.getReactionCounts(p)
		return Signals.createComputed(function(p2)
			local emojiSetsStore = GetEmojiSetsStore(p2)
			return toSheetUserReactions(displayReactions(p2), reactionCounts(p2) or {}, function(p3: string)
				return emojiSetsStore.getReactionType(p3, p2)
			end)
		end)
	end, { p })

	return (SignalsReact.useSignalState(v))
end

return useSheetUserReactions
