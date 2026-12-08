local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local useTokens = Foundation.Hooks.useTokens

local Toast = Foundation.Toast

local function WorkshopToast(props)
	local v = useTokens()

	local onDismiss = props.onDismiss
	React.useEffect(function()
		local thread = task.delay(5, onDismiss)
		return function()
			task.cancel(thread)
		end
	end, { onDismiss })

	return React.createElement("Frame", {
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -v.Padding.Large),
		Size = UDim2.new(1, -2 * v.Padding.Large, 0, 0),
		ZIndex = 10
	}, {
		MaxWidth = React.createElement("UISizeConstraint", { MaxSize = Vector2.new(400, 1e999) }),
		Toast = React.createElement(Toast, {
			title = props.title,
			actions = props.actions,
			width = UDim.new(1, 0),
			testId = props.testId
		})
	})
end

return WorkshopToast
