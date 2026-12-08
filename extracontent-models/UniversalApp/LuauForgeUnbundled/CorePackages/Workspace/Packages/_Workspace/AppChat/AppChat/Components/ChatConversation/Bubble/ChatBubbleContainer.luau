local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox")
local colorSystem = UIBlox.Common.Style.ColorSystem
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local ChatBubbleEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Bubble/ChatBubbleEnum")
local ChatBubbleGroupable = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Bubble/ChatBubbleGroupable")

local useStyle = UIBlox.Core.Style.useStyle
local useSelectedTheme = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.useSelectedTheme
local RepliedToMarker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Bubble/RepliedToMarker")
local FocusedBubbleContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Bubble/FocusedBubbleContext")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local colorMode = Foundation.Enums.ColorMode

local unfilteredMessageColorConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/unfilteredMessageColorConfig")
local FFlagAppChatConsoleFocusFixes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConsoleFocusFixes")
local FFlagAppChatBubbleThemeTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatBubbleThemeTokens")
local fFlagAppChatEnableReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatEnableReactions

local BUBBLE_VARIANTS = ChatBubbleEnum.BUBBLE_VARIANTS

local v5 = {
	isIncoming = false,
	hasTail = false,
	padding = 12,
	LayoutOrder = 0,
	isPending = false,
	isAssetCard = false,
	isRepliedTo = false,
	isPressed = false,
	isLastMessageInMessageGroup = false,
	[React.Change.AbsoluteSize] = function(p2) end
}

local function ChatBubbleContainer(p2)
	local joined = Cryo.Dictionary.join(v5, p2)
	local v6 = useTokens()
	local v8

	if FFlagAppChatConsoleFocusFixes then
		v8 = { radius = UDim.new(0, v6.Size.Size_500) }
	else
		v8 = Foundation.Enums.CursorType.RoundedSlot
	end

	local v9 = useCursor(v8)

	local v10 = useStyle()
	local children = joined.children or {}
	local isIncoming = joined.isIncoming
	local isPending = joined.isPending

	local v11 = useSelectedTheme()

	local state, setState = React.useState(v10.Theme.UIDefault)
	local v12 = if fFlagAppChatEnableReactions then React.useContext(FocusedBubbleContext) else nil

	local function setBubbleStyle()
		local v13

		if joined.isRepliedTo and FFlagAppChatBubbleThemeTokens then
			v13 = {
				Color = v6.Color.Shift.Shift_200.Color3,
				Transparency = v6.Color.Shift.Shift_200.Transparency
			}
		elseif joined.isRepliedTo then
			v13 = { Color = 0, Transparency = 0 }
			local v14 = if v11 == string.lower(colorMode.Light) then colorSystem.Gray[30] else colorSystem.Gray[90]
			v13.Color = v14
		elseif joined.isAssetCard then
			v13 = {
				Color = v6.Color.Shift.Shift_400.Color3,
				Transparency = v6.Color.Shift.Shift_400.Transparency
			}
		elseif isIncoming then
			v13 = {
				Color = v6.Color.Shift.Shift_400.Color3,
				Transparency = v6.Color.Shift.Shift_400.Transparency
			}
		else
			v13 = {
				Color = v6.Color.System.Emphasis.Color3,
				Transparency = v6.Color.System.Emphasis.Transparency
			}
		end

		setState(v13)
	end

	local function setPressedBubbleStyle()
		if joined.isRepliedTo or joined.isPending then
			return
		end

		if FFlagAppChatBubbleThemeTokens then
			local v13

			if isIncoming or joined.isAssetCard then
				local press = v6.Color.State.Press
				v13 = { Color = press.Color3, Transparency = press.Transparency }
			else
				v13 = {
					Color = v6.Color.Extended.Blue.Blue_1000.Color3,
					Transparency = v6.Color.Extended.Blue.Blue_1000.Transparency
				}
			end

			setState(v13)
		else
			local v13

			if isIncoming then
				v13 = { Color = 0, Transparency = 0.35 }
				local v14 = if v11 == string.lower(colorMode.Light) then colorSystem.Gray[50] else colorSystem.Gray[70]
				v13.Color = v14
			elseif joined.isAssetCard then
				v13 = { Color = 0, Transparency = 0.4 }
				local v14 = if v11 == string.lower(colorMode.Light) then colorSystem.Gray[50] else colorSystem.Gray[70]
				v13.Color = v14
			else
				v13 = { Color = 0, Transparency = 0 }
				local v14 = if v11 == colorMode.Light then unfilteredMessageColorConfig.UnfilteredMessagePressedLightColor3 else unfilteredMessageColorConfig.UnfilteredMessagePressedDarkColor3
				v13.Color = v14

				v13.Transparency = unfilteredMessageColorConfig.UnfilteredMessageTransparency
			end

			setState(v13)
		end
	end

	React.useLayoutEffect(function()
		if joined.isPressed then
			setPressedBubbleStyle()
		else
			setBubbleStyle()
		end
	end, {
		joined.isPressed,
		joined.isRepliedTo,
		v11,
		isIncoming,
		isPending,
		joined.isAssetCard
	})

	local function getBubbleVariant(p3, p4, p5)
		if p3 and p4 or p5 then
			return BUBBLE_VARIANTS.SINGLE
		end

		if p3 then
			return BUBBLE_VARIANTS.TOP
		end

		if p4 then
			return BUBBLE_VARIANTS.BOTTOM
		end

		return BUBBLE_VARIANTS.MIDDLE
	end

	local v13 = { Color3 = state.Color, Transparency = state.Transparency }

	if v12 then
		local color3 = v6.Color.Surface.Surface_0.Color3
		local v14 = 1 - state.Transparency
		v13 = { Color3 = color3:Lerp(state.Color, v14), Transparency = 0 }
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v14 = {
		tag = "size-0-0 auto-xy",
		LayoutOrder = joined.LayoutOrder,
		BackgroundTransparency = 1,
		selection = {
			Selectable = not FFlagAppChatConsoleFocusFixes or not joined.isRepliedTo,
			SelectionImageObject = v9
		},
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, ChatBubbleEnum.REPLIED_TO_MARKER_GAP)
		},
		ref = 0
	}

	local v15 = if FFlagAppChatConsoleFocusFixes then joined.bubbleRef else nil
	v14.ref = v15

	local createElement2 = React.createElement
	local v18 = {
		alignment = isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
		children = children,
		imageStyle = v13,
		layoutOrder = 1,
		padding = joined.padding,
		variant = 0
	}
	local v19

	if v12 and v12.isUngrouped then
		v19 = BUBBLE_VARIANTS.SINGLE
	else
		local hasTail = joined.hasTail
		local isLastMessageInMessageGroup = joined.isLastMessageInMessageGroup
		local isRepliedTo = joined.isRepliedTo

		if hasTail and isLastMessageInMessageGroup or isRepliedTo then
			v19 = BUBBLE_VARIANTS.SINGLE
		elseif hasTail then
			v19 = BUBBLE_VARIANTS.TOP
		else
			v19 = if isLastMessageInMessageGroup then BUBBLE_VARIANTS.BOTTOM else BUBBLE_VARIANTS.MIDDLE
		end
	end

	v18.variant = v19
	local v16 = { bubble = createElement2(ChatBubbleGroupable, v18), repliedToMarker = 0 }

	local v20 = if joined.isRepliedTo then React.createElement(RepliedToMarker, {
		isIncoming = isIncoming,
		layoutOrder = joined.isIncoming and 0 or 2
	}) else nil
	v16.repliedToMarker = v20
	return createElement(view, v14, v16)
end

return React.memo(ChatBubbleContainer)
