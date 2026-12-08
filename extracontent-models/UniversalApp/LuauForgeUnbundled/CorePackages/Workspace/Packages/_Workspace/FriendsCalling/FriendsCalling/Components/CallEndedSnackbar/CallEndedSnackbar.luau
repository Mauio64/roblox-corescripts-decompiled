local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")

local getCallEndedMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallEndedSnackbar/getCallEndedMessage")

local snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useTokens = Foundation.Hooks.useTokens

local function CallEndedSnackbar(p2)
	local v5 = useTokens()
	local v6 = getCallEndedMessage(p2.endReason)

	if v6 == nil then
		return nil
	end

	return React.createElement(snackbar_DEPRECATED, {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -math.max(20, v5.Padding.XLarge)),
		testId = p2.testId or "friends-calling-call-ended-snackbar",
		title = v6
	})
end

return CallEndedSnackbar
