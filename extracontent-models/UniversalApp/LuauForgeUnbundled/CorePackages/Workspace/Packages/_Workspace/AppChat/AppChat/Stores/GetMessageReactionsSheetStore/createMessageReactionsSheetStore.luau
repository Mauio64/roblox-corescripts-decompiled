local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")

local function createMessageReactionsSheetStore()
	local signal, v5 = Signals.createSignal(nil)

	return {
		getOpenSheet = signal,
		openSheet = function(p2, p3)
			v5({ conversationId = p2, messageId = p3 })
		end,
		closeSheet = function()
			v5(nil)
		end
	}
end

return createMessageReactionsSheetStore
