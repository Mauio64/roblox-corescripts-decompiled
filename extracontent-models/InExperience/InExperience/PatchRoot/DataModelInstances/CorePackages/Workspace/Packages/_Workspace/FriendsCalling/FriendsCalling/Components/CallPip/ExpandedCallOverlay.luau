local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local CallParticipantCard = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local HeaderBar = Foundation.HeaderBar
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useElapsedText(connectedAt: number?)
	local state, setState = React.useState(nil)
	React.useEffect(function()
		if connectedAt == nil then
			setState(nil)
			return
		end

		local v = true
		local function tick()
			if not v then
				return
			end

			local v2 = math.max(0, (math.floor(os.clock() - connectedAt)))
			setState(string.format("%02d:%02d", math.floor(v2 / 60), v2 % 60))
			task.delay(1, tick)
		end
		tick()
		return function()
			v = false
		end
	end, { connectedAt })
	return state
end

local function ExpandedCallOverlay(props)
	local participant = props.participants[1]
	local v = useTokens()
	local selfParticipant = props.selfParticipant
	local v2

	if selfParticipant == nil then
		v2 = false
	else
		v2 = selfParticipant.status == FriendsCallingParticipantStatus.Muted
	end

	local v3 = props.callVolume == 0
	local text = useElapsedText(props.connectedAt)
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(nil)
	local position, v4 = React.useBinding(UDim2.fromScale(0, 0))
	React.useLayoutEffect(function()
		if state == nil or state2 == nil then
			return
		end

		local v5 = state
		local v6 = state2
		local function sync() -- 1 equivalent call inferred from this helper
			local v7 = v6.AbsolutePosition - v5.AbsolutePosition + v6.AbsoluteSize / 2
			v4(UDim2.fromOffset(v7.X, v7.Y))
		end

		sync() -- inferred equivalent call
		local absolutePositionChangedConnection = state2:GetPropertyChangedSignal("AbsolutePosition"):Connect(sync)
		local absoluteSizeChangedConnection = state2:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
		return function()
			absolutePositionChangedConnection:Disconnect()
			absoluteSizeChangedConnection:Disconnect()
		end
	end, { state, state2 })
	local createElement = React.createElement
	local v5 = {
		ref = setState,
		tag = {
			["size-full bg-surface-100"] = true,
			["stroke-standard stroke-default radius-large clip"] = props.hasRoundedCorners
		}
	}

	local createElement2 = React.createElement
	local v6 = {
		padding = { top = UDim.new(0, props.topPadding) },
		ref = props.onDragInputTarget,
		tag = "col align-x-center size-full",
		testId = "friends-calling-pip-drag-target"
	}

	local createElement3 = React.createElement

	local createElement4 = React.createElement
	local root = HeaderBar.Root

	local children = {
		Leading = React.createElement(HeaderBar.Leading, nil, {
			Spacer = React.createElement(View, { ref = setState2, tag = "size-1000-1000" })
		}),
		Content = 0,
		Trailing = 0
	}

	local createElement5 = React.createElement
	local content = HeaderBar.Content
	local createElement6 = React.createElement

	local createElement7 = React.createElement
	local text2

	if participant == nil then
		text2 = props.isRinging and "Ringing" or ""
	else
		text2 = participant.name
	end

	local v7 = {
		Title = createElement7(Text, {
			LayoutOrder = 1,
			Text = text2,
			tag = "auto-xy text-title-large content-emphasis",
			testId = "friends-calling-pip-title"
		}),
		Timer = 0
	}
	local timer

	if text ~= nil then
		timer = React.createElement(Text, {
			LayoutOrder = 2,
			Text = text,
			tag = "auto-xy text-body-medium content-default",
			testId = "friends-calling-pip-timer"
		})
	end

	v7.Timer = timer
	children.Content = createElement5(content, nil, {
		Titles = createElement6(View, { tag = "col align-x-center auto-xy" }, v7)
	})

	children.Trailing = React.createElement(HeaderBar.Trailing, nil, {
		Spacer = React.createElement(View, { tag = "size-1000-1000" })
	})
	local children2 = {
		Header = createElement3(View, {
			LayoutOrder = 1,
			ref = passInputThrough,
			tag = "size-full-0 auto-y"
		}, {
			Bar = createElement4(root, {
				hasBackground = false,
				testId = "friends-calling-pip-header"
			}, children)
		}),
		Body = 0,
		Actions = 0
	}

	local createElement8 = React.createElement
	local playerCard

	if participant ~= nil then
		playerCard = React.createElement(CallParticipantCard, {
			userId = participant.userId,
			name = participant.name,
			statusText = participant.statusText,
			isMuted = participant.isMuted,
			isSpeaking = participant.isSpeaking,
			isDimmed = participant.isDimmed,
			showStatusAnimation = participant.showStatusAnimation,
			testId = "friends-calling-pip-player-card"
		})
	end

	children2.Body = createElement8(
		View,
		{
			LayoutOrder = 2,
			ref = passInputThrough,
			tag = "fill size-full-0 padding-x-xlarge padding-bottom-xxlarge"
		},
		{ PlayerCard = playerCard }
	)

	local createElement9 = React.createElement

	local createElement10 = React.createElement
	local message

	if props.onOpenChat then
		message = React.createElement(IconButton, {
			LayoutOrder = 1,
			icon = IconName.SpeechBubbleAlignCenter,
			isCircular = true,
			onActivated = props.onOpenChat,
			size = InputSize.Large,
			testId = "friends-calling-pip-message"
		})
	end

	local createElement11 = React.createElement
	local icon

	if v3 then
		icon = IconName.HeadphonesSlash
	else
		icon = IconName.Headphones
	end

	local children3 = {
		Message = message,
		Speaker = createElement11(IconButton, {
			LayoutOrder = 2,
			icon = icon,
			isCircular = true,
			onActivated = function()
				props.onToggleConversationAudio(not v3)
			end,
			size = InputSize.Large,
			testId = "friends-calling-pip-speaker"
		}),
		Microphone = 0,
		EndCall = 0
	}

	local createElement12 = React.createElement
	local icon2

	if v2 then
		icon2 = IconName.MicrophoneSlash
	else
		icon2 = IconName.Microphone
	end

	children3.Microphone = createElement12(IconButton, {
		LayoutOrder = 3,
		icon = icon2,
		isCircular = true,
		onActivated = function()
			props.onToggleMicrophone(not v2)
		end,
		size = InputSize.Large,
		testId = "friends-calling-pip-microphone"
	})

	children3.EndCall = React.createElement(
		View,
		{
			LayoutOrder = 4,
			onActivated = props.onEndCall,
			tag = "align-x-center align-y-center size-1200-1200 radius-circle bg-system-alert",
			testId = "friends-calling-pip-end-call"
		},
		{
			Icon = React.createElement(Icon, {
				name = IconName.X,
				ref = passInputThrough,
				size = IconSize.Medium,
				style = v.Color.Extended.White.White_100
			})
		}
	)
	children2.Actions = createElement9(
		View,
		{ LayoutOrder = 3, tag = "auto-xy padding-x-xlarge padding-bottom-xlarge" },
		{
			Pill = createElement10(
				View,
				{
					tag = "row align-y-center gap-medium auto-xy padding-medium radius-circle bg-over-media-0"
				},
				children3
			)
		}
	)
	return createElement(View, v5, {
		Stack = createElement2(View, v6, children2),
		Collapse = React.createElement(IconButton, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = position,
			ZIndex = 2,
			icon = IconName.TwoArrowsToCenter,
			onActivated = props.onCollapse
		})
	})
end

return ExpandedCallOverlay
