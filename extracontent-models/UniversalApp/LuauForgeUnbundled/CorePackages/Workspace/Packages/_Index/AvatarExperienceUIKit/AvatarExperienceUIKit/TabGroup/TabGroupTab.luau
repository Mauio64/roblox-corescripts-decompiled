local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Foundation")
local useTokens = Foundation.Hooks.useTokens

local getFixedTabHeight = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/Utils/getFixedTabHeight")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags")
local fFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local fFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea
local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/SharedFlags").FFlagLuaAppAddTestIdsForArrow

local text = Foundation.Text
local view = Foundation.View

local v5 = { Transparency = 1 }

local v6 = {
	FillDirection = Enum.FillDirection.Vertical,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	SortOrder = Enum.SortOrder.LayoutOrder
}

local v7 = { Transparency = 1 }

local v8 = { offset = 0 }

local function TabGroupTabComponent(props, p2)
	local v9 = useTokens()
	local v10

	if props.isActive then
		v10 = props.activeTextStyle or v9.Color.Content.Emphasis
	else
		v10 = props.textStyle or v9.Color.Content.Muted
	end

	local fontStyle = props.fontStyle or v9.Typography.TitleLarge
	local v11 = props.padding or Vector2.new(v9.Padding.Small, v9.Padding.Medium)

	local createElement = React.createElement
	local v13 = {
		ref = p2,
		onActivated = props.onActivated,
		backgroundStyle = v5,
		padding = 0,
		Size = 0,
		AutomaticSize = 0,
		layout = 0,
		cursor = 0,
		LayoutOrder = 0,
		testId = 0
	}

	if fFlagAXCategoryMenuVisualFixes then
		v11 = Vector2.new(v11.X, 0)
	end

	v13.padding = v11

	local v14 = if fFlagAXCategoryMenuVisualFixes then UDim2.fromOffset(0, getFixedTabHeight(v9)) else UDim2.fromScale(0, 0)
	v13.Size = v14

	local v15 = if fFlagAXCategoryMenuVisualFixes then Enum.AutomaticSize.X else Enum.AutomaticSize.XY
	v13.AutomaticSize = v15
	v13.layout = if fFlagAXCategoryMenuVisualFixes then v6 else nil
	local v17 = if fFlagAXCategoryMenuVisualFixes and fFlagAXCategoryTabFullRowTapArea then v8 else nil
	v13.cursor = v17
	v13.LayoutOrder = props.LayoutOrder
	local v18 = if fFlagLuaAppAddTestIdsForArrow then props.testId else nil
	v13.testId = v18
	return createElement(view, v13, {
		Text = React.createElement(text, {
			Text = props.text,
			textStyle = v10,
			fontStyle = fontStyle,
			Size = UDim2.fromScale(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			backgroundStyle = v7
		})
	})
end

return (React.forwardRef(TabGroupTabComponent))
