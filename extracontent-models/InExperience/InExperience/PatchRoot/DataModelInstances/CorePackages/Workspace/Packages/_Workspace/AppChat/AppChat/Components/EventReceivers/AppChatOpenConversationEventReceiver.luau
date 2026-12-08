local parent = script:FindFirstAncestor("AppChat").Parent

local React = require(parent.React)
require(parent.SocialCommon)
local openConversationRequestSignal = require(script.Parent.openConversationRequestSignal)

return function(p): nil
	React.useEffect(function()
		local connection = openConversationRequestSignal:connect(p.navigateToChat)
		return function()
			connection:disconnect()
		end
	end, { p.navigateToChat })

	return nil
end
