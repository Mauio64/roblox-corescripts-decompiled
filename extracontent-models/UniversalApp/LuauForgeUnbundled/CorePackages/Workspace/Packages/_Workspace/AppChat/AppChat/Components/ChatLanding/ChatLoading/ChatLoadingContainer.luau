local Roact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Roact")

local withStyle = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox").Style.withStyle
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ChatLoading/ChatLoadingIndicator")

local fFlagAppIaScrollAway = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppIaScrollAway
local extended = Roact.PureComponent:extend("ChatLoadingContainer")

extended.defaultProps = {
	topBarHeight = 0,
	cellHeight = 64,
	cellWidth = 375,
	topPadding = fFlagAppIaScrollAway and 0 or nil
}

function extended.render(p2)
	local pageBackgroundTransparency = p2.props.pageBackgroundTransparency
	return withStyle(function(p3)
		local createElement = Roact.createElement
		local chatLoadingContainer = {
			Name = "ChatLoadingContainer",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = p3.Theme.BackgroundDefault.Color,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ClipsDescendants = true
		}
		local v6 = if pageBackgroundTransparency == nil then p3.Tokens.Color.None.Transparency else pageBackgroundTransparency
		chatLoadingContainer.BackgroundTransparency = v6

		local v7 = {
			UIListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				FillDirection = Enum.FillDirection.Vertical
			}),
			UIPadding = 0,
			ChatLoadingFrame = 0
		}

		local v8 = if fFlagAppIaScrollAway and p2.props.topPadding > 0 then Roact.createElement("UIPadding", {
			PaddingTop = UDim.new(0, p2.props.topPadding)
		}) else nil
		v7.UIPadding = v8

		v7.ChatLoadingFrame = Roact.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				LayoutOrder = 2
			},
			{
				ChatLoadingIndicator = Roact.createElement(module2, {
					cellHeight = p2.props.cellHeight,
					cellWidth = p2.props.cellWidth,
					pageBackgroundTransparency = pageBackgroundTransparency
				})
			}
		)
		return createElement("Frame", chatLoadingContainer, v7)
	end)
end

return extended
