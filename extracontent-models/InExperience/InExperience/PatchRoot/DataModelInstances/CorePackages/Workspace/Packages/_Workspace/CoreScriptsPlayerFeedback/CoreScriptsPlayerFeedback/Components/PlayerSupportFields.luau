local parent = script.Parent.Parent.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local View = Foundation.View
local Text = Foundation.Text
local Dropdown = Foundation.Dropdown
local TextArea = Foundation.TextArea
local Checkbox = Foundation.Checkbox
local InputSize = Foundation.Enums.InputSize
local InputVariant = Foundation.Enums.InputVariant

local function PlayerSupportFields(props)
	local v = Foundation.Hooks.useTokens()
	local labels = props.labels

	local createElement = React.createElement

	local createElement2 = React.createElement

	local v2 = {
		Label = React.createElement(Text, {
			Text = labels.CategoryLabel,
			tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
			textStyle = v.Color.Content.Emphasis,
			LayoutOrder = 1
		}),
		DropdownBorder = 0
	}

	local createElement3 = React.createElement
	local v3 = {
		Size = UDim2.new(1, -v.Stroke.Standard * 2, 0, 0),
		Position = UDim2.new(0, v.Stroke.Standard, 0, 0),
		tag = "auto-y radius-medium",
		stroke = {
			Color = v.Color.Stroke.Default.Color3,
			Thickness = v.Stroke.Standard,
			Transparency = v.Color.Stroke.Default.Transparency
		},
		cornerRadius = UDim.new(0, v.Radius.Medium),
		LayoutOrder = 2
	}

	local createElement4 = React.createElement
	local root = Dropdown.Root
	local v4

	if props.category ~= "" then
		v4 = props.category
	end

	v2.DropdownBorder = createElement3(View, v3, {
		Dropdown = createElement4(root, {
			label = "",
			value = v4,
			placeholder = labels.CategoryPlaceholder,
			items = props.categoryOptions,
			size = InputSize.Medium,
			variant = InputVariant.Utility,
			width = UDim.new(1, 0),
			onItemChanged = function(p)
				props.setCategory((tostring(p)))
			end
		})
	})
	local children = {
		CategorySection = createElement2(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 1
		}, v2),
		Description = React.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			GroupTransparency = props.category == "" and 0.75 or 0,
			LayoutOrder = 2
		}, {
			Label = React.createElement(Text, {
				Text = labels.DescriptionLabel,
				tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
				textStyle = v.Color.Content.Emphasis,
				LayoutOrder = 1
			}),
			InputBorderSlot = React.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 2
			}, {
				InputBorder = React.createElement(View, {
					Size = UDim2.new(1, -v.Stroke.Standard * 2, 0, 0),
					Position = UDim2.new(0, v.Stroke.Standard, 0, 0),
					tag = "auto-y radius-medium",
					stroke = {
						Color = v.Color.Stroke.Default.Color3,
						Thickness = v.Stroke.Standard,
						Transparency = v.Color.Stroke.Default.Transparency
					},
					cornerRadius = UDim.new(0, v.Radius.Medium)
				}, {
					Input = React.createElement(TextArea, {
						text = props.description,
						onChanged = props.setDescription,
						placeholder = props.descriptionPlaceholder,
						label = "",
						hint = "",
						width = UDim.new(1, 0),
						variant = InputVariant.Utility,
						numLines = 4,
						size = InputSize.Medium,
						isDisabled = props.category == ""
					})
				})
			}),
			Hint = React.createElement(Text, {
				Text = labels.DescriptionHint,
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left text-align-y-top",
				textStyle = v.Color.Content.Emphasis,
				LayoutOrder = 3
			})
		}),
		CapturesSection = 0,
		ShareCheckboxRow = 0
	}
	local capturesSection

	if props.captureSection then
		capturesSection = React.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = 3 }, {
			Content = props.captureSection
		})
	end

	children.CapturesSection = capturesSection

	local createElement5 = React.createElement
	local v5 = {
		tag = "col gap-xsmall size-full-0 auto-y",
		LayoutOrder = props.captureSection and 4 or 3
	}

	local createElement6 = React.createElement
	local label

	if props.forceShareUserId then
		label = labels.ShareUserIdLabelRequired
	else
		label = labels.ShareUserIdLabel
	end

	children.ShareCheckboxRow = createElement5(View, v5, {
		Checkbox = createElement6(Checkbox, {
			label = label,
			isChecked = props.shareUserId,
			isDisabled = props.forceShareUserId,
			onActivated = props.setShareUserId,
			size = InputSize.Medium,
			LayoutOrder = 1
		}),
		HintRow = React.createElement(View, {
			tag = "size-full-0 auto-y",
			padding = {
				left = UDim.new(0, v.Size.Size_600 + v.Gap.Medium)
			},
			LayoutOrder = 2
		}, {
			Hint = React.createElement(Text, {
				Text = labels.ShareUserIdHint,
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted"
			})
		})
	})
	return createElement(View, { tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 1 }, children)
end

return PlayerSupportFields
