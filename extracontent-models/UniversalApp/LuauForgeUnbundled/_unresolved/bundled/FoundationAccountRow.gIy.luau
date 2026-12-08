local module = require("@luauforge/bundled/gHQ")

local module2 = require("@luauforge/bundled/gHZ")
local foundation = module.Foundation
local view = foundation.View
local text = foundation.Text
local avatar = foundation.Avatar
local icon = foundation.Icon
local inputSize = foundation.Enums.InputSize
local iconName = foundation.Enums.IconName
local iconSize = foundation.Enums.IconSize
local iconVariant = foundation.Enums.IconVariant
local useTokens = foundation.Hooks.useTokens

local function renderSelectionIndicator(isSelected, testId)
	local createElement = module2.createElement

	local createElement2 = module2.createElement
	local v10 = if isSelected then iconName.CircleCheck else iconName.Circle
	local v9 = { name = v10, size = iconSize.Large, variant = 0, testId = 0 }
	local v11 = if isSelected then iconVariant.Filled else iconVariant.Regular
	v9.variant = v11
	local v12 = if testId then `{testId}--{isSelected and "selected" or "unselected"}` else nil
	v9.testId = v12
	return createElement(view, { LayoutOrder = 2, tag = "row align-y-center auto-xy" }, {
		Indicator = createElement2(icon, v9)
	})
end

local function FoundationAccountRow(props)
	local v5 = useTokens()

	local v6 = props.trailingContent

	if v6 == nil and props.isSelected ~= nil then
		v6 = renderSelectionIndicator(props.isSelected, props.testId)
	end

	local createElement = module2.createElement
	local v8 = {
		tag = "row wrap align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-medium",
		LayoutOrder = props.layoutOrder,
		onActivated = props.onActivated,
		testId = props.testId
	}
	local v9 = {
		Avatar = module2.createElement(avatar, {
			LayoutOrder = 0,
			userId = props.userId,
			size = inputSize.Large,
			includeProfileFrame = props.includeProfileFrame,
			backgroundStyle = {
				Color3 = v5.Color.Shift.Shift_300.Color3,
				Transparency = v5.Color.Shift.Shift_300.Transparency
			},
			tag = "auto-y"
		}),
		AccountInfo = 0,
		RightStatus = 0
	}

	local createElement2 = module2.createElement

	local v12 = {
		DisplayName = module2.createElement(text, {
			Text = props.primaryText,
			tag = "size-full-0 auto-y text-title-large text-align-x-left",
			LayoutOrder = 0,
			TextTruncate = Enum.TextTruncate.SplitWord
		}),
		Username = 0
	}

	local v13 = if props.secondaryText then module2.createElement(text, {
		Text = props.secondaryText,
		tag = "size-full-0 auto-y text-body-small text-align-x-left",
		LayoutOrder = 1,
		TextTruncate = Enum.TextTruncate.SplitWord
	}) else nil
	v12.Username = v13
	v9.AccountInfo = createElement2(view, {
		tag = "col items-start fill auto-y",
		LayoutOrder = 1
	}, v12)

	v9.RightStatus = v6
	return createElement(view, v8, v9)
end

return FoundationAccountRow
