local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Reactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Reactions")

local GetMessageReactionsSheetStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsSheetStore")
local useMessageReactionCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useMessageReactionCounts")

local function MessageReactionChip(props)
	local v5 = useMessageReactionCounts(props.messageId)

	local v6 = React.useCallback(function()
		GetMessageReactionsSheetStore(false).openSheet(props.conversationId, props.messageId)
	end, { props.conversationId, props.messageId })

	if v5 == nil then
		return nil
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v7 = {
		tag = {
			["col align-y-bottom size-full-600"] = true,
			["align-x-left"] = props.isIncoming,
			["align-x-right"] = not props.isIncoming
		},
		ZIndex = 2,
		LayoutOrder = props.layoutOrder,
		testId = "MessageReactionChip"
	}
	local v9

	if not props.isHidden then
		local createElement2 = React.createElement
		local reactionChip = Reactions.ReactionChip

		if props.isDisabled then
			v6 = nil
		end

		v9 = createElement2(reactionChip, { reactionCounts = v5, onActivated = v6 })
	end

	return createElement(view, v7, { ReactionChip = v9 })
end

return React.memo(MessageReactionChip)
