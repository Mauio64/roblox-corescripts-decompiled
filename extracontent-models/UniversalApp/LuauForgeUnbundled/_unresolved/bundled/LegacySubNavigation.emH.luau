local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/emq")
require("@luauforge/bundled/emg")
local inputTypeConstants = require("@luauforge/bundled/emu").InputTypeConstants
local useInputType = require("@luauforge/bundled/emv").Hooks.useInputType

local module3 = require("@luauforge/bundled/emw")
local module4 = require("@luauforge/bundled/emy")
local module5 = require("@luauforge/bundled/emA")
local module6 = require("@luauforge/bundled/emr")
local module7 = require("@luauforge/bundled/emF")
local module8 = require("@luauforge/bundled/emG")

local springAnimatedItem = module2.Utility.SpringAnimatedItem
local useStyle = module2.Core.Style.useStyle

local function mapAnimatedValuesToProps(p2)
	return { Size = UDim2.new(1, 0, 0, p2.height) }
end

local function LegacySubNavigation(props)
	local theme = useStyle().Theme
	local v5 = useInputType()

	local ref = module.useRef(nil)
	local v6 = module8()

	local state, setState = module.useState(nil)

	local state2, setState2 = module.useState(false)

	local subcategories = props.subcategories
	local activeCategoryId = props.activeCategoryId
	local activeSubcategoryId = props.activeSubcategoryId

	local v7 = module.useCallback(function()
		local current = if activeSubcategoryId then v6[activeSubcategoryId].current else nil

		if current == nil then
			setState2(false)
			return
		end

		if ref.current then
			module7(ref.current, current)
		end

		setState(current)
		setState2(true)
	end, { activeSubcategoryId, v6 })

	local ref2 = module.useRef(v7)
	ref2.current = v7

	module.useEffect(function()
		ref2.current()

		local current = ref.current

		if not current then
			return nil
		end

		local absoluteWindowSizeChangedConnection = current:GetPropertyChangedSignal("AbsoluteWindowSize"):Once(function()
			ref2.current()
		end)
		return function()
			absoluteWindowSizeChangedConnection:Disconnect()
		end
	end, {})

	local ref3 = module.useRef({
		category = activeCategoryId,
		subcategory = activeSubcategoryId,
		subcategories = subcategories
	})

	module.useEffect(function()
		local current = ref3.current
		local v8 = current.category ~= activeCategoryId

		if v8 and ref.current then
			ref.current.CanvasPosition = Vector2.zero
		end

		if v8 or current.subcategory ~= activeSubcategoryId or current.subcategories ~= subcategories then
			ref2.current()
		end

		ref3.current = {
			category = activeCategoryId,
			subcategory = activeSubcategoryId,
			subcategories = subcategories
		}
	end, { activeCategoryId, activeSubcategoryId, subcategories })

	local v8 = module.useMemo(function()
		local result = {}

		if subcategories then
			for k, subcategory in subcategories do
				table.insert(result, v6[subcategory.id])
			end
		end

		return result
	end, { subcategories, v6 })

	local v9 = module.useCallback(function(p2)
		if ref.current then
			ref.current.CanvasSize = UDim2.new(0, p2.AbsoluteSize.X, 1, 0)
		end
	end, {})

	local children = {
		Layout = module.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, module6.SUB_NAV_BUTTON_PADDING)
		}),
		Padding = module.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, module6.SUB_NAV_SIDE_PADDING),
			PaddingRight = UDim.new(0, module6.SUB_NAV_SIDE_PADDING)
		})
	}

	if subcategories then
		for k, subcategory in subcategories do
			children[subcategory.id] = module.createElement(module3, {
				id = subcategory.id,
				text = subcategory.text,
				layoutOrder = k,
				isSelected = subcategory.id == activeSubcategoryId,
				onActivated = props.onSubcategoryActivated,
				frameRef = v6[subcategory.id]
			})
		end
	end

	if v5 == inputTypeConstants.Gamepad then
		state2 = false
	end

	local v10 = not subcategories and 0 or props.navHeight

	local createElement = module.createElement
	local animatedFrame = springAnimatedItem.AnimatedFrame
	local v11 = {
		regularProps = {
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundColor3 = theme.BackgroundContrast.Color,
			BackgroundTransparency = theme.BackgroundContrast.Transparency,
			BorderSizePixel = 0,
			LayoutOrder = props.layoutOrder,
			ClipsDescendants = true
		},
		animatedValues = { height = v10 },
		mapValuesToProps = mapAnimatedValuesToProps,
		springOptions = module6.SPRING_SETTINGS
	}

	local createElement2 = module.createElement
	local v15 = {
		SubNavFrame = module.createElement(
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

	local v17 = if state2 then module.createElement(module4, {
		scrollingFrameRef = ref,
		selectedButtonInstance = state
	}) else nil
	v15.Highlight = v17
	return createElement(animatedFrame, v11, {
		ScrollingList = createElement2(module5, {
			content = v15,
			scrollingFrameRef = ref,
			buttonRefs = v8,
			buttonPadding = module6.SUB_NAV_BUTTON_PADDING,
			childWidgetIndex = activeCategoryId,
			useIntroScroll = true
		})
	})
end

return LegacySubNavigation
