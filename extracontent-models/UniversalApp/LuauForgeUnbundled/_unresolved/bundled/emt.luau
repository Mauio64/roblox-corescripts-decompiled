local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/emh")
require("@luauforge/bundled/emg")
local inputTypeConstants = require("@luauforge/bundled/emu").InputTypeConstants
local useInputType = require("@luauforge/bundled/emv").Hooks.useInputType

local module3 = require("@luauforge/bundled/emw")
local module4 = require("@luauforge/bundled/emy")
local module5 = require("@luauforge/bundled/emA")
local module6 = require("@luauforge/bundled/emF")
local module7 = require("@luauforge/bundled/emG")

local useTokens = module2.Hooks.useTokens

local function LegacyMainNavigation(props)
	local state, setState = module.useState(nil)

	local v5 = module7()
	local ref = module.useRef(nil)

	local v6 = useTokens()
	local v7 = useInputType()

	local categories = props.categories

	local activeCategoryId = props.activeCategoryId
	local v8 = module.useCallback(function()
		local current = if activeCategoryId then v5[activeCategoryId].current else nil

		if current == nil then
			setState(nil)
			return
		end

		if ref.current then
			module6(ref.current, current)
		end

		setState(current)
	end, { activeCategoryId, v5, categories })

	module.useEffect(function()
		v8()
	end, { v8 })

	local v9 = module.useCallback(function(p2)
		if ref.current then
			ref.current.CanvasSize = UDim2.new(0, p2.AbsoluteSize.X, 1, 0)
		end
	end, {})

	local onCategoryActivated = props.onCategoryActivated
	local buttons = props.buttons
	local v10 = props.supportButtons

	if v10 then
		v10 = not (buttons == nil) and #buttons > 0
	end

	local size_1300 = v6.Size.Size_1300
	local size_600 = v6.Size.Size_600

	local children = {
		Layout = module.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	for k, category in categories do
		children[category.id] = module.createElement(module3, {
			id = category.id,
			text = category.text,
			layoutOrder = k,
			isSelected = category.id == activeCategoryId,
			onActivated = onCategoryActivated,
			frameRef = v5[category.id],
			testId = category.testId
		})
	end

	if v10 and buttons then
		children.RightPadding = module.createElement(module2.View, {
			tag = "auto-xy",
			Size = UDim2.new(0, size_1300 * #buttons + size_600, 1, 0),
			BackgroundTransparency = 1,
			LayoutOrder = #categories + 1,
			ref = v5.RightPadding
		})
	end

	local v11 = module.useMemo(function()
		local result = {}

		for k, category in categories do
			table.insert(result, v5[category.id])
		end

		if v10 then
			table.insert(result, v5.RightPadding)
		end

		return result
	end, { categories, v10, v5 })

	local v12 = v7 ~= inputTypeConstants.Gamepad or props.subcategorySelected

	local createElement = module.createElement
	local v14 = {
		ClipsDescendants = true,
		BackgroundColor3 = v6.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = v6.Color.Surface.Surface_0.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		Size = UDim2.new(1, 0, 0, props.navHeight),
		ZIndex = props.zIndex
	}

	local createElement2 = module.createElement
	local v18 = {
		NavFrame = module.createElement(
			"Frame",
			{
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundTransparency = 1,
				[module.Change.AbsoluteSize] = v9
			},
			children
		),
		Highlight = 0
	}

	local v20 = if v12 then module.createElement(module4, {
		scrollingFrameRef = ref,
		useArrowHighlight = props.subcategorySelected,
		selectedButtonInstance = state
	}) else nil
	v18.Highlight = v20
	local v17 = {
		content = v18,
		scrollingFrameRef = ref,
		buttonRefs = v11,
		buttonPadding = 0,
		onSizeChanged = v8,
		supportButtons = props.supportButtons,
		buttons = buttons,
		buttonCellWidth = size_1300,
		buttonsGradientWidth = size_600,
		backgroundColor = 0
	}

	local v21 = if props.supportButtons then v6.Color.Surface.Surface_0.Color3 else nil
	v17.backgroundColor = v21
	return createElement("Frame", v14, { ScrollingList = createElement2(module5, v17) })
end

return module.memo(LegacyMainNavigation)
