local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local ExpChatShared = require(parent.ExpChatShared)
local SharedFlags = require(parent.SharedFlags)

local useInterpolatedClientSettings = require(parent.ExpChatIntegration.useInterpolatedClientSettings)
local useChatWindowSettings = require(parent.ExpChatIntegration.useChatWindowSettings)
local FFlagFriendsChatAddTopBarDivider = require(script.Parent.Parent.Flags.FFlagFriendsChatAddTopBarDivider)
local FriendsChatFacePile = require(script.Parent.FriendsChatFacePile)
local resolveFade = require(script.Parent.Parent.Utils.resolveFade)

local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)
local useIsCallButtonEligible

if FFlagFriendsCallingClientGate_DEV then
	useIsCallButtonEligible = require(parent.AppChat.useIsCallButtonEligible)
else
	useIsCallButtonEligible = nil
end

local useIsCallButtonDisabled

if FFlagFriendsCallingClientGate_DEV then
	useIsCallButtonDisabled = require(parent.FriendsCalling.useIsCallButtonDisabled)
else
	useIsCallButtonDisabled = nil
end

local startConversationCall

if FFlagFriendsCallingClientGate_DEV then
	startConversationCall = require(parent.AppChat.startConversationCall)
else
	startConversationCall = nil
end

local View = Foundation.View
local Divider = Foundation.Divider
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens

local v = ExpChatShared.Logger:new(script.Name)

local function FriendsChatConversationHeaderBar(props)
	local v2 = useTokens()
	local v3 = useChatWindowSettings()
	local v4 = React.useMemo(function()
		return {
			BackgroundColor3 = v3.ChatWindowBackgroundColor3,
			BackgroundTransparency = v3.ChatWindowBackgroundTransparency
		}
	end, { v3 })

	local chatWindowSettings = props.chatWindowSettings
	local v5 = useInterpolatedClientSettings(chatWindowSettings or v4)
	local fontFace

	if chatWindowSettings then
		fontFace = chatWindowSettings.FontFace
	else
		fontFace = nil
	end

	local v6 = React.useMemo(function()
		if fontFace == nil then
			return nil
		end

		local clone = table.clone(v2.Typography.TitleMedium)
		local font

		if typeof(fontFace) == "Font" then
			font = Font.new(fontFace.Family, Enum.FontWeight.Bold, fontFace.Style)
		else
			font = fontFace
		end

		clone.Font = font

		return { title = clone }
	end, { v2, fontFace })

	local onBack = props.onBack

	local onActivated = React.useCallback(function()
		v:info("Back button activated")

		if onBack then
			onBack()
		end
	end, { onBack })

	local ref = React.useRef(nil)
	React.useEffect(function()
		local current = ref.current

		if current and props.onAbsoluteSizeChanged then
			props.onAbsoluteSizeChanged(current)
		end
	end, { props.onAbsoluteSizeChanged })

	local conversationId = props.conversationId
	local v7

	if FFlagFriendsCallingClientGate_DEV and useIsCallButtonEligible then
		v7 = useIsCallButtonEligible(conversationId)
	else
		v7 = false
	end

	local isDisabled

	if FFlagFriendsCallingClientGate_DEV then
		isDisabled = useIsCallButtonDisabled()
	else
		isDisabled = false
	end

	local onActivated2

	if startConversationCall ~= nil then
		onActivated2 = React.useCallback(function()
			if conversationId == nil then
				return
			end

			local v8

			if FFlagFriendsCallingDebugTraceLua then
				v8 = FriendsCallingTelemetrySurface.FriendsChatConversationHeaderBar
			end

			startConversationCall(conversationId, v8)
		end, { conversationId })
	end

	local createElement = React.createElement
	local v8 = {
		Name = "FriendsChatConversationHeaderBar",
		BackgroundColor3 = v5.BackgroundColor3 or v2.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = props.suppressBackground and 1 or resolveFade(
			v5.BackgroundTransparency,
			props.transparencyValue
		),
		Active = props.interactable == nil or props.interactable,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = props.layoutOrder,
		ZIndex = props.zIndex,
		[React.Change.AbsoluteSize] = props.onAbsoluteSizeChanged,
		[React.Event.MouseEnter] = props.onHovered,
		[React.Event.MouseLeave] = props.onUnhovered,
		ref = ref
	}

	local createElement2 = React.createElement
	local v9 = {
		Name = "FriendsChatConversationHeaderContent",
		BackgroundTransparency = 1,
		GroupTransparency = resolveFade(0, props.transparencyValue),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		Interactable = props.interactable,
		ZIndex = props.zIndex
	}

	local createElement3 = React.createElement

	local v10 = {
		BackButton = React.createElement(IconButton, {
			icon = IconName.ChevronLargeLeft,
			variant = ButtonVariant.Utility,
			size = ButtonSize.XSmall,
			onActivated = onActivated,
			testId = "friends-chat-back-button",
			LayoutOrder = 1,
			ref = props.backButtonRef
		}),
		FacePileContainer = 0,
		CallButton = 0
	}

	local createElement4 = React.createElement

	local createElement5 = React.createElement
	local v11 = {
		participantUserIds = props.participantUserIds,
		localUserId = props.localUserId,
		titleText = props.titleText,
		titleStyle = 0,
		onActivated = 0,
		selectable = 0
	}
	local titleStyle

	if v6 then
		titleStyle = v6.title
	end

	v11.titleStyle = titleStyle
	v11.onActivated = props.onActivated
	v11.selectable = props.onActivated ~= nil or nil
	v10.FacePileContainer = createElement4(View, { tag = "fill size-0-800", LayoutOrder = 2 }, {
		FacePile = createElement5(FriendsChatFacePile, v11)
	})
	local callButton

	if FFlagFriendsCallingClientGate_DEV and conversationId and v7 and onActivated2 then
		callButton = React.createElement(IconButton, {
			icon = IconName.Phone,
			isCircular = true,
			size = InputSize.Small,
			onActivated = onActivated2,
			isDisabled = isDisabled,
			testId = "friends-chat-call-button",
			LayoutOrder = 3
		})
	end

	v10.CallButton = callButton
	local v12 = {
		Row = createElement3(
			View,
			{
				tag = "row align-y-center gap-small size-full-0 auto-y padding-x-small padding-y-small"
			},
			v10
		),
		BottomDivider = 0
	}
	local bottomDivider

	if FFlagFriendsChatAddTopBarDivider then
		bottomDivider = React.createElement(Divider, {
			Position = UDim2.new(0, 0, 1, -1),
			Size = UDim2.new(1, 0, 0, 1),
			ZIndex = props.zIndex
		})
	end

	v12.BottomDivider = bottomDivider
	return createElement("Frame", v8, {
		Content = createElement2("CanvasGroup", v9, v12)
	})
end

return FriendsChatConversationHeaderBar
