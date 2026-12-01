local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecb")
local module3 = require("@luauforge/bundled/ecj")
local arrowNavV2 = require("@luauforge/bundled/ebz").Components.ArrowNavV2

local module4 = require("@luauforge/bundled/eck")
local module5 = require("@luauforge/bundled/ecv")

local images = module3.App.ImageSet.Images
local useTokens = module2.Hooks.useTokens

local iconsactionscycleLeft = images["icons/actions/cycleLeft"]
local iconsactionscycleRight = images["icons/actions/cycleRight"]

local function LegacyArrowFrame(props)
	local v5 = useTokens()
	local state, setState = module.useState(false)

	local v6 = module.useCallback(function()
		setState(true)
	end, {})
	local v7 = module.useCallback(function()
		setState(false)
	end, {})

	local v8 = props.supportButtons and 0 or -module4.ARROW_PADDING
	local v9

	if props.supportButtons and props.areButtonsVisible then
		v9 = -props.buttonsWidth
	else
		v9 = module4.ARROW_PADDING - module4.ARROW_SIZE
	end

	local defaultUseProps = props.defaultUseProps
	local v10 = module.useMemo(function()
		return {
			scrollingFrameRef = defaultUseProps.scrollingFrameRef,
			buttonRefs = defaultUseProps.buttonRefs,
			buttonWidth = nil,
			numButtons = nil,
			padOutsideEdges = nil,
			buttonPadding = defaultUseProps.buttonPadding,
			updateCanvasPosition = defaultUseProps.updateCanvasPosition
		}
	end, { defaultUseProps })

	local v11 = if state then props.isVisibleLeft else false
	local v12 = if state then props.isVisibleRight else false

	local createElement = module.createElement
	local v14 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = props.ZIndex,
		[module.Event.MouseEnter] = v6,
		[module.Event.MouseLeave] = v7
	}

	local v16 = if props.supportButtons then module.createElement(arrowNavV2, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, v8, 0.5, 0),
		Visible = v11,
		navDirection = module4.NavigationDirection.IS_LEFT,
		defaultUseProps = v10,
		tokens = v5
	}) else module.createElement(module5, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, v8, 0.5, 0),
		Image = iconsactionscycleLeft,
		Visible = v11,
		navDirection = module4.NavigationDirection.IS_LEFT,
		defaultUseProps = props.defaultUseProps
	})

	local v17 = if props.supportButtons then module.createElement(arrowNavV2, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, v9, 0.5, 0),
		Visible = v12,
		navDirection = module4.NavigationDirection.IS_RIGHT,
		defaultUseProps = v10,
		tokens = v5
	}) else module.createElement(module5, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(1, v9, 0.5, 0),
		Image = iconsactionscycleRight,
		Visible = v12,
		navDirection = module4.NavigationDirection.IS_RIGHT,
		defaultUseProps = props.defaultUseProps
	})
	return createElement("Frame", v14, { ArrowLeft = v16, ArrowRight = v17 })
end

return module.memo(LegacyArrowFrame)
