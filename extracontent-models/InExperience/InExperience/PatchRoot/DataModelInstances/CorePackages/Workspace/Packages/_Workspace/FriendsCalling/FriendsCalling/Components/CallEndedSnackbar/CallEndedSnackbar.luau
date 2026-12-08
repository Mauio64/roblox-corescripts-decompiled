local parent = script:FindFirstAncestor("FriendsCalling").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local getCallEndedMessage = require(script.Parent.getCallEndedMessage)

local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useTokens = Foundation.Hooks.useTokens

local function CallEndedSnackbar(p)
	local v = useTokens()
	local callEndedMessage = getCallEndedMessage(p.endReason)

	if callEndedMessage == nil then
		return nil
	end

	return React.createElement(Snackbar_DEPRECATED, {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -math.max(20, v.Padding.XLarge)),
		testId = p.testId or "friends-calling-call-ended-snackbar",
		title = callEndedMessage
	})
end

return CallEndedSnackbar
