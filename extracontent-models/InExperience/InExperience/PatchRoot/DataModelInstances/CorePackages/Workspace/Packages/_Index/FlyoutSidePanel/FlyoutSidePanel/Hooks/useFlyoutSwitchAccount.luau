local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local parent = FlyoutSidePanel.Parent

local React = require(parent.React)
local SharedExperimentDefinition = require(parent.SharedExperimentDefinition)
local FlyoutAccountSwitcherIXP = SharedExperimentDefinition.FlyoutAccountSwitcherIXP
local FlyoutAnalytics = require(FlyoutSidePanel.Analytics.FlyoutAnalytics)
local SharedFlags = require(parent.SharedFlags)
local FFlagFlyoutKeepSwitchAccountBottomButton = SharedFlags.FFlagFlyoutKeepSwitchAccountBottomButton

local function useFlyoutSwitchAccount(callback, callback2)
	local ref = React.useRef(nil)

	local v = React.useCallback(function(source: string)
		local current = ref.current

		if current then
			current()
		end

		callback2()
		local onFlyoutSwitchAccountClicked = FlyoutAnalytics.onFlyoutSwitchAccountClicked

		if not FFlagFlyoutKeepSwitchAccountBottomButton then
			source = FlyoutAccountSwitcherIXP.getClickSource()
		end

		onFlyoutSwitchAccountClicked({ source = source })

		if callback then
			callback()
		end
	end, { callback2, callback })

	local onProfileActivated = React.useCallback(function()
		v(FlyoutAccountSwitcherIXP.getClickSource())
	end, { v })

	local onBottomButtonActivated = React.useCallback(function()
		v("bottom_button")
	end, { v })

	local ref2 = React.useRef(nil)

	if not callback then
		onProfileActivated = nil
	end

	if not callback then
		onBottomButtonActivated = nil
	end

	return {
		onProfileActivated = onProfileActivated,
		onBottomButtonActivated = onBottomButtonActivated,
		anchorRef = ref2,
		dismissRef = ref
	}
end

return useFlyoutSwitchAccount
