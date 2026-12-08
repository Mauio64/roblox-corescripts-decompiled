local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local ColorSystem = UIBlox.Common.Style.ColorSystem
local Cryo = require(parent.Cryo)
local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local ChatBubbleGroupable = require(script.Parent.ChatBubbleGroupable)

local useStyle = UIBlox.Core.Style.useStyle
local RoactUtils = require(parent.RoactUtils)
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local RepliedToMarker = require(script.Parent.RepliedToMarker)
local FocusedBubbleContext = require(script.Parent.FocusedBubbleContext)

local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local ColorMode = Foundation.Enums.ColorMode

local unfilteredMessageColorConfig = require(AppChat.Flags.unfilteredMessageColorConfig)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatBubbleThemeTokens = require(AppChat.Flags.FFlagAppChatBubbleThemeTokens)
local SharedFlags = require(parent.SharedFlags)
local FFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions

local BUBBLE_VARIANTS = ChatBubbleEnum.BUBBLE_VARIANTS

local v = {
	isIncoming = false,
	hasTail = false,
	padding = 12,
	LayoutOrder = 0,
	isPending = false,
	isAssetCard = false,
	isRepliedTo = false,
	isPressed = false,
	isLastMessageInMessageGroup = false,
	[React.Change.AbsoluteSize] = function(_) end
}

local function ChatBubbleContainer(p)
	local joined = Cryo.Dictionary.join(v, p)
	local v2 = useTokens()
	local v3

	if FFlagAppChatConsoleFocusFixes then
		v3 = { radius = UDim.new(0, v2.Size.Size_500) }
	else
		v3 = Foundation.Enums.CursorType.RoundedSlot
	end

	local selectionImageObject = useCursor(v3)

	local v4 = useStyle()
	local children = joined.children or {}
	local isIncoming = joined.isIncoming
	local isPending = joined.isPending

	local v5 = useSelectedTheme()

	local state, setState = React.useState(v4.Theme.UIDefault)
	local v6

	if FFlagAppChatEnableReactions then
		v6 = React.useContext(FocusedBubbleContext)
	end

	local function setBubbleStyle()
		local v7

		if joined.isRepliedTo and FFlagAppChatBubbleThemeTokens then
			v7 = {
				Color = v2.Color.Shift.Shift_200.Color3,
				Transparency = v2.Color.Shift.Shift_200.Transparency
			}
		elseif joined.isRepliedTo then
			v7 = { Color = 0, Transparency = 0 }
			local color

			if v5 == string.lower(ColorMode.Light) then
				color = ColorSystem.Gray[30]
			else
				color = ColorSystem.Gray[90]
			end

			v7.Color = color
		elseif joined.isAssetCard then
			v7 = {
				Color = v2.Color.Shift.Shift_400.Color3,
				Transparency = v2.Color.Shift.Shift_400.Transparency
			}
		elseif isIncoming then
			v7 = {
				Color = v2.Color.Shift.Shift_400.Color3,
				Transparency = v2.Color.Shift.Shift_400.Transparency
			}
		else
			v7 = {
				Color = v2.Color.System.Emphasis.Color3,
				Transparency = v2.Color.System.Emphasis.Transparency
			}
		end

		setState(v7)
	end

	local function setPressedBubbleStyle()
		if joined.isRepliedTo or joined.isPending then
			return
		end

		if FFlagAppChatBubbleThemeTokens then
			local v7

			if isIncoming or joined.isAssetCard then
				local press = v2.Color.State.Press
				v7 = { Color = press.Color3, Transparency = press.Transparency }
			else
				v7 = {
					Color = v2.Color.Extended.Blue.Blue_1000.Color3,
					Transparency = v2.Color.Extended.Blue.Blue_1000.Transparency
				}
			end

			setState(v7)
		else
			local v7

			if isIncoming then
				v7 = { Color = 0, Transparency = 0.35 }
				local color

				if v5 == string.lower(ColorMode.Light) then
					color = ColorSystem.Gray[50]
				else
					color = ColorSystem.Gray[70]
				end

				v7.Color = color
			elseif joined.isAssetCard then
				v7 = { Color = 0, Transparency = 0.4 }
				local color

				if v5 == string.lower(ColorMode.Light) then
					color = ColorSystem.Gray[50]
				else
					color = ColorSystem.Gray[70]
				end

				v7.Color = color
			else
				v7 = { Color = 0, Transparency = 0 }
				local color

				if v5 == ColorMode.Light then
					color = unfilteredMessageColorConfig.UnfilteredMessagePressedLightColor3
				else
					color = unfilteredMessageColorConfig.UnfilteredMessagePressedDarkColor3
				end

				v7.Color = color

				v7.Transparency = unfilteredMessageColorConfig.UnfilteredMessageTransparency
			end

			setState(v7)
		end
	end

	React.useLayoutEffect(function()
		if joined.isPressed then
			setPressedBubbleStyle()
		else
			setBubbleStyle()
		end
	end, { joined.isPressed, joined.isRepliedTo, v5, isIncoming, isPending, joined.isAssetCard })

	local function getBubbleVariant(hasTail, isLastMessageInMessageGroup, isRepliedTo) -- 1 equivalent call inferred from this helper
		if hasTail and isLastMessageInMessageGroup or isRepliedTo then
			return BUBBLE_VARIANTS.SINGLE
		end

		if hasTail then
			return BUBBLE_VARIANTS.TOP
		end

		if isLastMessageInMessageGroup then
			return BUBBLE_VARIANTS.BOTTOM
		end

		return BUBBLE_VARIANTS.MIDDLE
	end

	local imageStyle = { Color3 = state.Color, Transparency = state.Transparency }

	if v6 then
		local color3 = v2.Color.Surface.Surface_0.Color3
		local v7 = 1 - state.Transparency
		imageStyle = { Color3 = color3:Lerp(state.Color, v7), Transparency = 0 }
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v7 = {
		tag = "size-0-0 auto-xy",
		LayoutOrder = joined.LayoutOrder,
		BackgroundTransparency = 1,
		selection = {
			Selectable = not FFlagAppChatConsoleFocusFixes or not joined.isRepliedTo,
			SelectionImageObject = selectionImageObject
		},
		layout = {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, ChatBubbleEnum.REPLIED_TO_MARKER_GAP)
		},
		ref = 0
	}
	local ref

	if FFlagAppChatConsoleFocusFixes then
		ref = joined.bubbleRef
	end

	v7.ref = ref

	local createElement2 = React.createElement
	local v8 = {
		alignment = isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
		children = children,
		imageStyle = imageStyle,
		layoutOrder = 1,
		padding = joined.padding,
		variant = 0
	}
	local variant

	if v6 and v6.isUngrouped then
		variant = BUBBLE_VARIANTS.SINGLE
	else
		variant = getBubbleVariant(joined.hasTail, joined.isLastMessageInMessageGroup, joined.isRepliedTo) -- inferred equivalent call
	end

	v8.variant = variant
	local v9 = {
		bubble = createElement2(ChatBubbleGroupable, v8),
		repliedToMarker = 0
	}
	local repliedToMarker

	if joined.isRepliedTo then
		repliedToMarker = React.createElement(RepliedToMarker, {
			isIncoming = isIncoming,
			layoutOrder = joined.isIncoming and 0 or 2
		})
	end

	v9.repliedToMarker = repliedToMarker
	return createElement(view, v7, v9)
end

return React.memo(ChatBubbleContainer)
