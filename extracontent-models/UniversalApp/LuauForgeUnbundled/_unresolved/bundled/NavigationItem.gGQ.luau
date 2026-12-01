local module = require("@luauforge/bundled/gpo")
local module2 = require("@luauforge/bundled/gsK")

local controlState = module2.Enums.ControlState
local icon = module2.Icon
local iconSize = module2.Enums.IconSize
local stateLayerAffordance = module2.Enums.StateLayerAffordance
local text = module2.Text
local view = module2.View
local useTokens = module2.Hooks.useTokens

local function NavigationItem(props)
	local v5 = useTokens()
	local scale = v5.Config.UI.Scale
	local state, setState = module.useState(false)

	local v6 = module.useCallback(function(p2)
		setState(p2 == controlState.Selected or p2 == controlState.SelectedPressed)
	end, {})

	local createElement = module.createElement
	local v8 = {
		LayoutOrder = props.layoutOrder,
		Size = UDim2.new(1, 0, 0, 48 * scale),
		onActivated = 0,
		selection = 0,
		onStateChanged = 0,
		ref = 0,
		stateLayer = 0,
		tag = 0,
		testId = 0
	}
	local v9 = if not props.isDisabled then props.onActivated else nil
	v8.onActivated = v9
	v8.selection = (props.isDisabled or props.nextSelectionDown ~= nil) and {
		Selectable = props.isDisabled ~= true,
		NextSelectionDown = props.nextSelectionDown
	} or nil

	v8.onStateChanged = v6
	v8.ref = props.selectionRef
	v8.stateLayer = { affordance = stateLayerAffordance.None }

	v8.tag = {
		["row align-y-center padding-left-xsmall radius-medium"] = true,
		["bg-shift-200"] = state
	}

	v8.testId = props.testId
	return createElement(view, v8, {
		Leading = module.createElement(view, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(40 * scale, 40 * scale),
			tag = "row align-x-center align-y-center"
		}, {
			Icon = module.createElement(icon, {
				name = props.icon,
				size = iconSize.Large,
				style = v5.Color.Content.Emphasis
			})
		}),
		Label = module.createElement(view, {
			LayoutOrder = 2,
			tag = "fill auto-y padding-x-small"
		}, {
			Text = module.createElement(text, {
				Text = props.text,
				tag = "size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end content-emphasis"
			})
		})
	})
end

return NavigationItem
