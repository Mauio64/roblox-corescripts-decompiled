local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local flyoutAccountSwitcherIXP = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedExperimentDefinition").FlyoutAccountSwitcherIXP
local FlyoutAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Analytics/FlyoutAnalytics")
local fFlagFlyoutKeepSwitchAccountBottomButton = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagFlyoutKeepSwitchAccountBottomButton

local function useFlyoutSwitchAccount(callback, callback2)
	local ref = React.useRef(nil)

	local v5 = React.useCallback(function(source)
		local current = ref.current

		if current then
			current()
		end

		callback2()
		local onFlyoutSwitchAccountClicked = FlyoutAnalytics.onFlyoutSwitchAccountClicked

		if not fFlagFlyoutKeepSwitchAccountBottomButton then
			source = flyoutAccountSwitcherIXP.getClickSource()
		end

		onFlyoutSwitchAccountClicked({ source = source })

		if callback then
			callback()
		end
	end, { callback2, callback })

	local v6 = React.useCallback(function()
		v5(flyoutAccountSwitcherIXP.getClickSource())
	end, { v5 })

	local v7 = React.useCallback(function()
		v5("bottom_button")
	end, { v5 })

	local ref2 = React.useRef(nil)

	if not callback then
		v6 = nil
	end

	if not callback then
		v7 = nil
	end

	return {
		onProfileActivated = v6,
		onBottomButtonActivated = v7,
		anchorRef = ref2,
		dismissRef = ref
	}
end

return useFlyoutSwitchAccount
