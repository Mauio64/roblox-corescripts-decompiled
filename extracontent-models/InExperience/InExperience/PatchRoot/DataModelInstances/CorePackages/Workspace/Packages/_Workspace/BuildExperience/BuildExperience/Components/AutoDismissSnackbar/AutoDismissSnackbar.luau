local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)
local Responsive = require(parent.Responsive)

local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED

local function AutoDismissSnackbar(props)
	local v = Foundation.Hooks.useOverlay()
	local v2 = Foundation.Hooks.useTokens()

	local v3 = Responsive.usePreferredInput() == Responsive.Input.Directional

	React.useEffect(function()
		local thread = task.delay(props.autoDismissSeconds, props.onClose)
		return function()
			task.cancel(thread)
		end
	end, { props.autoDismissSeconds, props.onClose })

	if v == nil then
		return nil
	end

	local createPortal = ReactRoblox.createPortal
	local createElement = React.createElement
	local v4 = {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
		ZIndex = 999,
		title = props.title,
		onClose = 0,
		testId = 0
	}
	local onClose

	if not v3 then
		onClose = props.onClose
	end

	v4.onClose = onClose
	v4.testId = props.testId
	return createPortal(createElement(Snackbar_DEPRECATED, v4), v)
end

return AutoDismissSnackbar
