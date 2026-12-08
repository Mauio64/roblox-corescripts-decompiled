local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View

local iconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

local function IconTextTileContent(props)
	local testId = props.testId or "IconTextTileContent"
	local captionSmall = useTokens().Typography.CaptionSmall

	local createElement = React.createElement

	local v7 = {
		Icon = React.createElement(icon, {
			LayoutOrder = 1,
			name = props.iconName,
			size = iconSize.Small,
			testId = `{testId}.Icon`
		}),
		TextRow = 0
	}

	local createElement2 = React.createElement
	local v9 = {
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, (math.ceil(2 * captionSmall.FontSize * captionSmall.LineHeight))),
		tag = "row"
	}

	local v10 = {
		Text = React.createElement(text, {
			LayoutOrder = 1,
			Text = props.text,
			tag = "fill size-0-full text-caption-small text-wrap text-align-x-left text-align-y-bottom text-truncate-end content-emphasis",
			testId = `{testId}.Text`
		}),
		Suffix = 0
	}

	local v11 = if props.suffix ~= nil then React.createElement(text, {
		LayoutOrder = 2,
		Text = props.suffix,
		tag = "size-0-full auto-x text-caption-small text-align-y-bottom content-emphasis",
		testId = `{testId}.Suffix`
	}) else nil
	v10.Suffix = v11
	v7.TextRow = createElement2(view, v9, v10)
	return createElement(view, {
		tag = "col flex-y-between size-full padding-small",
		testId = testId
	}, v7)
end

return IconTextTileContent
