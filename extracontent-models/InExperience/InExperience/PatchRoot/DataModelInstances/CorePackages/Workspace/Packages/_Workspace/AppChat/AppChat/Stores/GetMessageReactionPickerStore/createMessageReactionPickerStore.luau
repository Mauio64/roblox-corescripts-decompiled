local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

require(parent.React)
local Signals = require(parent.Signals)

require(AppChat.Components.ChatConversation.MessageReactions.ReactionTelemetryConstants)

local function createMessageReactionPickerStore()
	local signal, v = Signals.createSignal(nil)

	local signal2, v2 = Signals.createSignal(nil)

	local function setShown(p) -- 3 equivalent calls inferred from this helper
		local v3 = signal2(false)
		v2(p)

		if v3 ~= nil and v3 ~= p then
			v3.onShownEnded()
		end
	end

	return {
		getOpenPicker = signal,
		getShownPicker = signal2,
		openPicker = function(p)
			v(p)
			setShown(p) -- inferred equivalent call
		end,
		closePicker = function()
			v(nil)
		end,
		closePickerForMessage = function(p: string)
			local v3 = signal(false)

			if v3 ~= nil and v3.messageId == p then
				v(nil)
			end

			local v4 = signal2(false)

			if v4 ~= nil and v4.messageId == p then
				setShown(nil) -- inferred equivalent call
			end
		end,
		onPickerClosed = function()
			if signal(false) == nil then
				setShown(nil) -- inferred equivalent call
			end
		end
	}
end

return createMessageReactionPickerStore
