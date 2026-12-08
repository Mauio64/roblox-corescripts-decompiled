local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ReactRoblox")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Responsive")

local snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED

local function AutoDismissSnackbar(props)
	local v5 = Foundation.Hooks.useOverlay()
	local v6 = Foundation.Hooks.useTokens()

	local v7 = Responsive.usePreferredInput() == Responsive.Input.Directional

	React.useEffect(function()
		local thread = task.delay(props.autoDismissSeconds, props.onClose)
		return function()
			task.cancel(thread)
		end
	end, { props.autoDismissSeconds, props.onClose })

	if v5 == nil then
		return nil
	end

	local createPortal = ReactRoblox.createPortal
	local createElement = React.createElement
	local v9 = {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -v6.Padding.XLarge),
		ZIndex = 999,
		title = props.title,
		onClose = 0,
		testId = 0
	}
	local v10 = if not v7 then props.onClose else nil
	v9.onClose = v10
	v9.testId = props.testId
	return createPortal(createElement(snackbar_DEPRECATED, v9), v5)
end

return AutoDismissSnackbar
