local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View

local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local function IconTextTileContent(props)
	local testId = props.testId or "IconTextTileContent"
	local captionSmall = useTokens().Typography.CaptionSmall

	local createElement = React.createElement

	local v = {
		Icon = React.createElement(Icon, {
			LayoutOrder = 1,
			name = props.iconName,
			size = IconSize.Small,
			testId = `{testId}.Icon`
		}),
		TextRow = 0
	}

	local createElement2 = React.createElement
	local v2 = {
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, (math.ceil(2 * captionSmall.FontSize * captionSmall.LineHeight))),
		tag = "row"
	}

	local v3 = {
		Text = React.createElement(Text, {
			LayoutOrder = 1,
			Text = props.text,
			tag = "fill size-0-full text-caption-small text-wrap text-align-x-left text-align-y-bottom text-truncate-end content-emphasis",
			testId = `{testId}.Text`
		}),
		Suffix = 0
	}
	local suffix

	if props.suffix ~= nil then
		suffix = React.createElement(Text, {
			LayoutOrder = 2,
			Text = props.suffix,
			tag = "size-0-full auto-x text-caption-small text-align-y-bottom content-emphasis",
			testId = `{testId}.Suffix`
		})
	end

	v3.Suffix = suffix
	v.TextRow = createElement2(View, v2, v3)
	return createElement(View, {
		tag = "col flex-y-between size-full padding-small",
		testId = testId
	}, v)
end

return IconTextTileContent
