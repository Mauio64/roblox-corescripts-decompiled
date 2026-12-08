local module = require("@luauforge/bundled/iNA")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iMu")
local module4 = require("@luauforge/bundled/iNB")
local module5 = require("@luauforge/bundled/iNC")

local iconName = module2.Enums.IconName
local iconSize = module2.Enums.IconSize
local list = module2.List
local isBuilderIcon = module2.Utility.isBuilderIcon

local uiblox = module.Migration.uiblox

local context = module3.createContext(0)

local function hasContent(items): boolean
	if typeof(items) == "table" and not module3.isValidElement(items) then
		for k, item in items do
			if item ~= false then
				return true
			end
		end

		return false
	end

	return items ~= nil and items ~= false
end

local function noop() end

local function partId(p2, p3)
	if p2 then
		return `{p2}--{p3}`
	end

	return nil
end

local function SduiExpandableListItem(props)
	local v5 = module2.Hooks.useTokens()
	local v6 = module3.useContext(context)
	local testId = props.testId

	local children = props.children
	local v7

	if typeof(children) == "table" and not module3.isValidElement(children) then
		local flag = true

		for k, child in children do
			if child ~= false then
				v7 = true
				flag = false
				break
			end
		end

		if flag then
			v7 = false
		end
	else
		v7 = not (children == nil) and children ~= false
	end

	local trailing = props.trailing
	local v8

	if typeof(trailing) == "table" and not module3.isValidElement(trailing) then
		local flag = true

		for k, v9 in trailing do
			if v9 ~= false then
				v8 = true
				flag = false
				break
			end
		end

		if flag then
			v8 = false
		end
	else
		v8 = not (trailing == nil) and trailing ~= false
	end

	local state, setState = module3.useState(props.initiallyExpanded == true)
	local v9 = props.isExpanded ~= nil

	if v9 then
		state = props.isExpanded == true
	end

	local ref = module3.useRef(state)
	ref.current = state
	local function toggle()
		local v10 = not ref.current
		ref.current = v10

		if not v9 then
			setState(v10)
		end

		if props.onExpandedChanged then
			props.onExpandedChanged(v10)
		end
	end

	local v10 = props.toggleOnPress == true and v7
	local v11

	if v10 then
		v11 = toggle
	else
		v11 = props.onActivated

		if not v11 then
			v11 = if v7 then toggle else nil
		end
	end

	local v12 = v6 == 0 and "text-label-medium content-emphasis" or "text-body-medium content-default"
	local v13 = v6 == 0
	local reducedMotion = module2.Hooks.usePreferences().reducedMotion
	local v14, v15 = module4.useAnimatedBinding(state and -180 or 0)
	module3.useEffect(function()
		local v16 = state and -180 or 0
		local v18 = if reducedMotion then module4.instant(v16) else module4.ease(v16, {
			easingStyle = v5.Ease.StandardOut,
			duration = v5.Time.Time_300
		})
		v15(v18)
	end, { state, reducedMotion, v5 })

	local v16, v17 = module3.useMemo(function()
		local leadingIcon = props.leadingIcon

		if leadingIcon == nil or leadingIcon == "" then
			return nil, false
		end

		local v18 = iconName[leadingIcon] or leadingIcon
		local v19 = uiblox[v18]

		if not (v19 or isBuilderIcon(v18)) then
			return module3.createElement(module2.Image, {
				Image = leadingIcon,
				Size = UDim2.fromOffset(v5.Size.Size_600, v5.Size.Size_600),
				cornerRadius = UDim.new(0, v5.Radius.Small),
				stroke = {
					Color = v5.Color.Stroke.Default.Color3,
					Transparency = v5.Color.Stroke.Default.Transparency,
					Thickness = v5.Stroke.Standard,
					BorderStrokePosition = Enum.BorderStrokePosition.Inner
				}
			}), false
		end

		local v20 = v6 > 0
		local createElement = module3.createElement
		local icon = module2.Icon

		if v19 then
			v18 = v19.name
		end

		local v22 = if v19 then v19.variant else nil
		local v23 = if v20 then v5.Size.Size_500 else v5.Size.Size_600
		local v24 = if not v20 then v5.Color.Content.Emphasis else nil
		local v25

		if v20 then
			local v26 = testId

			if v26 then
				v25 = `{v26}--leading-accessory`
			end
		end

		return createElement(icon, {
			name = v18,
			variant = v22,
			size = v23,
			style = v24,
			LayoutOrder = 1,
			testId = v25
		}), v20
	end, { props.leadingIcon, v6, testId, v5 })

	local createElement = module3.createElement
	local view = module2.View

	local v20 = if v8 then module3.createElement(
		module2.View,
		{ tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1 },
		props.trailing
	) else nil
	local v21

	if v7 then
		local createElement2 = module3.createElement
		local view2 = module2.View
		local v23 = if testId then `{testId}--toggle` else nil

		local createElement3 = module3.createElement
		local icon = module2.Icon
		local v25 = {
			name = iconName.ChevronSmallDown,
			size = iconSize.Large,
			style = v5.Color.Content.Emphasis,
			Rotation = v14,
			testId = 0
		}
		local v26 = if testId then `{testId}--chevron` else nil

		v25.testId = v26
		v21 = createElement2(
			view2,
			{
				tag = "size-600-600 radius-small",
				onActivated = toggle,
				testId = v23,
				LayoutOrder = 2
			},
			{ Chevron = createElement3(icon, v25) }
		)
	else
		v21 = module3.createElement(module2.View, {
			tag = "size-600-600",
			LayoutOrder = 2
		})
	end

	local element = createElement(view, {
		tag = {
			["row align-y-center gap-xsmall auto-xy"] = true,
			["padding-left-xsmall"] = v17
		},
		LayoutOrder = 3
	}, { Actions = v20, Toggle = v21 })

	local createElement2 = module3.createElement
	local view2 = module2.View
	local v22 = {
		tag = {
			["col gap-xxsmall size-full-0 auto-y"] = true,
			[props.tag or ""] = props.tag ~= nil
		},
		LayoutOrder = props.layoutOrder
	}

	local createElement3 = module3.createElement
	local view3 = module2.View
	local v26 = if testId then `{testId}--row` else nil

	local v25 = {
		tag = "size-full-0 auto-y padding-y-xsmall expandable-list-item-row",
		testId = v26,
		LayoutOrder = 1,
		ref = props.rowRef
	}

	local createElement4 = module3.createElement
	local view4 = module2.View
	local v28 = {
		key = "Highlight",
		tag = {
			["size-full radius-medium"] = true,
			["bg-shift-200"] = props.isSelected == true
		},
		testId = 0
	}
	local v29 = if testId then `{testId}--highlight` else nil

	v28.testId = v29
	local element2 = createElement4(view4, v28)

	local createElement5 = module3.createElement
	local view5 = module2.View
	local v30 = {
		key = "Press",
		tag = "size-full radius-medium",
		onActivated = v11 or noop,
		isDisabled = v11 == nil,
		selection = not v11 and { Selectable = false } or nil,
		testId = 0
	}
	local v31 = if testId then `{testId}--press` else nil

	v30.testId = v31
	local element3 = createElement5(view5, v30)

	local createElement6 = module3.createElement
	local view6 = module2.View
	local v32 = {
		key = "Content",
		tag = {
			["row align-y-center size-full-0 auto-y"] = true,
			["gap-small"] = v17 or v13,
			["gap-medium"] = not (v17 or v13)
		},
		padding = 0,
		ZIndex = 2,
		testId = 0
	}

	local v33 = {
		top = UDim.new(0, v5.Padding.Small),
		bottom = UDim.new(0, v5.Padding.Small),
		left = 0,
		right = 0
	}

	local newUDim = UDim.new
	local v35

	if v6 == 0 then
		v35 = v5.Padding.Medium
	else
		local v36 = v5.Size.Size_800 - v5.Size.Size_300
		v35 = v5.Size.Size_300 + (v6 - 1) * v36
	end

	v33.left = newUDim(0, v35 - (not v17 and 0 or v5.Size.Size_100))
	v33.right = UDim.new(0, v5.Padding.Small)
	v32.padding = v33

	v32.testId = testId
	local v37

	if v16 and not v17 then
		local createElement7 = module3.createElement
		local view7 = module2.View
		local v39 = if testId then `{testId}--leading-accessory` else nil

		v37 = createElement7(
			view7,
			{
				tag = "align-x-center align-y-center size-600-600",
				LayoutOrder = 1,
				testId = v39
			},
			v16
		)
	else
		v37 = v16
	end

	local createElement7 = module3.createElement
	local view7 = module2.View
	local v38 = {
		tag = {
			["col fill gap-xxsmall auto-y"] = true,
			["padding-y-xsmall"] = v6 == 0,
			["padding-left-small"] = v13 and v16 ~= nil,
			["padding-y-xxsmall"] = v6 > 0
		},
		LayoutOrder = 2
	}

	local createElement8 = module3.createElement
	local view8 = module2.View
	local v41 = if testId then `{testId}--title` else nil

	local v42 = {
		Name = module3.createElement(module2.Text, {
			Text = props.title or "",
			tag = {
				["shrink auto-xy text-no-wrap text-align-x-left text-truncate-end"] = true,
				[v12] = true
			},
			LayoutOrder = 1
		}),
		Badge = 0
	}
	local v43

	if props.isVerified then
		local createElement9 = module3.createElement
		local v45 = { size = iconSize.Small, LayoutOrder = 2, testId = 0 }
		local v46 = if testId then `{testId}--verified-badge` else nil

		v45.testId = v46
		v43 = createElement9(module5, v45)
	end

	v42.Badge = v43
	local v39 = {
		Title = createElement8(
			view8,
			{
				tag = "row align-y-top gap-xxsmall size-full-0 auto-y",
				LayoutOrder = 1,
				testId = v41
			},
			v42
		),
		Description = 0
	}

	local v44 = if props.description then module3.createElement(module2.Text, {
		Text = props.description,
		RichText = true,
		tag = "auto-xy text-body-small text-wrap text-align-x-left content-default",
		LayoutOrder = 2
	}) else nil
	v39.Description = v44
	local v24 = {
		Row = createElement3(view3, v25, {
			element2,
			element3,
			createElement6(view6, v32, {
				Leading = v37,
				Text = createElement7(view7, v38, v39),
				Trailing = element
			})
		}),
		Content = 0
	}
	local v45

	if v7 and state then
		local createElement9 = module3.createElement
		local root = list.Root
		local v46 = {
			size = props.size or module2.Enums.InputSize.Medium,
			hasDivider = false,
			LayoutOrder = 2,
			testId = 0
		}
		local v47 = if testId then `{testId}--content` else nil

		v46.testId = v47
		v45 = createElement9(root, v46, {
			Depth = module3.createElement(context.Provider, {
				value = v6 + 1
			}, {
				Rows = module3.createElement(
					module2.View,
					{ tag = "col gap-xxsmall size-full-0 auto-y" },
					props.children
				)
			})
		})
	end

	v24.Content = v45
	return createElement2(view2, v22, v24)
end

return {
	Component = module3.memo(SduiExpandableListItem),
	contentInset = function(p2, p3)
		if p3 == 0 then
			return p2.Padding.Medium
		end

		local v5 = p2.Size.Size_800 - p2.Size.Size_300
		return p2.Size.Size_300 + (p3 - 1) * v5
	end,
	rowPadding = function(p2)
		return p2.Padding.XSmall
	end,
	rowHeight = function(p2)
		return p2.Size.Size_600 + 2 * (p2.Padding.Small + p2.Padding.XSmall)
	end
}
