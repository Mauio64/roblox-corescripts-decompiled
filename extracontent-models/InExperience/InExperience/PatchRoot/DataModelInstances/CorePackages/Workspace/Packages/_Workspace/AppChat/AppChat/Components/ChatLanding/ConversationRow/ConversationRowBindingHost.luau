local parent = script:FindFirstAncestor("AppChat").Parent

local React = require(parent.React)
require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local ConversationRowView = require(script.Parent.ConversationRowView)
local useConversationRowBindingPresentation = require(script.Parent.useConversationRowBindingPresentation)
local useMarkedRowRef = require(script.Parent.useMarkedRowRef)

local function ConversationRowBindingHost(p)
	local v = useConversationRowBindingPresentation({ itemSignal = p.itemSignal })

	local v2 = useMarkedRowRef(p.itemSignal, v.rowRef)
	local v3 = React.useCallback(function(p2): boolean
		return p.itemSignal(p2).hideDivider == true
	end, { p.itemSignal })
	local hideDivider = SignalsReact.useSignalState(v3)

	if v.hasConversation then
		return React.createElement(ConversationRowView, {
			itemSignal = p.itemSignal,
			entryHeight = v.entryHeight,
			pagePaddingLeft = v.pagePaddingLeft,
			pagePaddingRight = v.pagePaddingRight,
			testId = v.testId,
			locatorTitle = v.locatorTitle,
			title = v.title,
			subtitleText = v.subtitleText,
			timestampText = v.timestampText,
			showSubscriptionBadge = v.showSubscriptionBadge,
			showUnread = v.showUnread,
			showSquadButton = v.showSquadButton,
			showTimestamp = v.showTimestamp,
			squadLocation = v.squadLocation,
			rowRef = v2 or v.rowRef,
			onRowActivated = v.onRowActivated,
			onSquadActivated = v.onSquadActivated,
			showBackground = v.showBackground,
			debugCellValue = v.debugCellValue,
			hideDivider = hideDivider
		})
	end

	return nil
end

return React.memo(ConversationRowBindingHost)
