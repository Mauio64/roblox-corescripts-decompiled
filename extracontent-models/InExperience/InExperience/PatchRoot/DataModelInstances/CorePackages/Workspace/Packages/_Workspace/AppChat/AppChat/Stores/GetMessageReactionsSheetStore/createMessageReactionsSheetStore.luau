local parent = script:FindFirstAncestor("AppChat").Parent

local Signals = require(parent.Signals)

local function createMessageReactionsSheetStore()
	local signal, v = Signals.createSignal(nil)

	return {
		getOpenSheet = signal,
		openSheet = function(conversationId: string, messageId: string)
			v({ conversationId = conversationId, messageId = messageId })
		end,
		closeSheet = function()
			v(nil)
		end
	}
end

return createMessageReactionsSheetStore
