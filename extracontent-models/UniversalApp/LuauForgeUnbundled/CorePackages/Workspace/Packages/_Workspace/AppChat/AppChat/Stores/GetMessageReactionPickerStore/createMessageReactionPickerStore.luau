require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/ReactionTelemetryConstants")

local function createMessageReactionPickerStore()
	local signal, v5 = Signals.createSignal(nil)

	local signal2, v6 = Signals.createSignal(nil)

	local function setShown(p2)
		local v7 = signal2(false)
		v6(p2)

		if v7 ~= nil and v7 ~= p2 then
			v7.onShownEnded()
		end
	end

	return {
		getOpenPicker = signal,
		getShownPicker = signal2,
		openPicker = function(p2)
			v5(p2)
			local v7 = signal2(false)
			v6(p2)

			if v7 ~= nil and v7 ~= p2 then
				v7.onShownEnded()
			end
		end,
		closePicker = function()
			v5(nil)
		end,
		closePickerForMessage = function(p2)
			local v7 = signal(false)

			if v7 ~= nil and v7.messageId == p2 then
				v5(nil)
			end

			local v8 = signal2(false)

			if v8 ~= nil and v8.messageId == p2 then
				local v9 = signal2(false)
				v6(nil)

				if v9 ~= nil and v9 ~= nil then
					v9.onShownEnded()
				end
			end
		end,
		onPickerClosed = function()
			if signal(false) == nil then
				local v7 = signal2(false)
				v6(nil)

				if v7 ~= nil and v7 ~= nil then
					v7.onShownEnded()
				end
			end
		end
	}
end

return createMessageReactionPickerStore
