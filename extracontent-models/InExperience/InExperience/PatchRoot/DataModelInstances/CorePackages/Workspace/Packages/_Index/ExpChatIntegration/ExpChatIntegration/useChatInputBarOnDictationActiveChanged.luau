local parent = script:FindFirstAncestor("ExpChatIntegration").Parent

local React = require(parent.React)

local useChatPlatform = require(script.Parent.useChatPlatform)

local function useChatInputBarOnDictationActiveChanged()
	local getTransparencyStore = useChatPlatform().getTransparencyStore

	return React.useCallback(function(flag: boolean)
		local transparencyStore = getTransparencyStore(false)

		if flag then
			transparencyStore.setDictationActive()
		else
			transparencyStore.clearDictationActive()
		end
	end, { getTransparencyStore })
end

return useChatInputBarOnDictationActiveChanged
