local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")

local CallParticipantCard = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallParticipant/CallParticipantCard")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local passInputThrough = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/passInputThrough")

local friendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local headerBar = Foundation.HeaderBar
local icon = Foundation.Icon
local iconButton = Foundation.IconButton
local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local inputSize = Foundation.Enums.InputSize
local text = Foundation.Text
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useElapsedText(connectedAt)
	local state, setState = React.useState(nil)
	React.useEffect(function()
		if connectedAt == nil then
			setState(nil)
			return
		end

		local v5 = true
		local function tick2()
			if not v5 then
				return
			end

			local v6 = math.max(0, (math.floor(os.clock() - connectedAt)))
			setState(string.format("%02d:%02d", math.floor(v6 / 60), v6 % 60))
			task.delay(1, tick2)
		end
		tick2()
		return function()
			v5 = false
		end
	end, { connectedAt })
	return state
end

local function ExpandedCallOverlay(props)
	local participant = props.participants[1]
	local v5 = useTokens()
	local selfParticipant = props.selfParticipant
	local v6

	if selfParticipant == nil then
		v6 = false
	else
		v6 = selfParticipant.status == friendsCallingParticipantStatus.Muted
	end

	local v7 = props.callVolume == 0
	local v8 = useElapsedText(props.connectedAt)
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(nil)
	local v9, v10 = React.useBinding(UDim2.fromScale(0, 0))
	React.useLayoutEffect(function()
		if state == nil or state2 == nil then
			return
		end

		local v11 = state
		local v12 = state2
		local function sync()
			local v13 = v12.AbsolutePosition - v11.AbsolutePosition + v12.AbsoluteSize / 2
			v10(UDim2.fromOffset(v13.X, v13.Y))
		end

		local v13 = v12.AbsolutePosition - v11.AbsolutePosition + v12.AbsoluteSize / 2
		v10(UDim2.fromOffset(v13.X, v13.Y))

		local absolutePositionChangedConnection = state2:GetPropertyChangedSignal("AbsolutePosition"):Connect(sync)
		local absoluteSizeChangedConnection = state2:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
		return function()
			absolutePositionChangedConnection:Disconnect()
			absoluteSizeChangedConnection:Disconnect()
		end
	end, { state, state2 })
	local createElement = React.createElement
	local v12 = {
		ref = setState,
		tag = {
			["size-full bg-surface-100"] = true,
			["stroke-standard stroke-default radius-large clip"] = props.hasRoundedCorners
		}
	}

	local createElement2 = React.createElement
	local v14 = {
		padding = { top = UDim.new(0, props.topPadding) },
		ref = props.onDragInputTarget,
		tag = "col align-x-center size-full",
		testId = "friends-calling-pip-drag-target"
	}

	local createElement3 = React.createElement

	local createElement4 = React.createElement
	local root = headerBar.Root

	local children3 = {
		Leading = React.createElement(headerBar.Leading, nil, {
			Spacer = React.createElement(view, {
				ref = setState2,
				tag = "size-1000-1000"
			})
		}),
		Content = 0,
		Trailing = 0
	}

	local createElement5 = React.createElement
	local content = headerBar.Content
	local createElement6 = React.createElement

	local createElement7 = React.createElement

	local v26 = if participant == nil then props.isRinging and "Ringing" or "" else participant.name
	local v23 = {
		Title = createElement7(text, {
			LayoutOrder = 1,
			Text = v26,
			tag = "auto-xy text-title-large content-emphasis",
			testId = "friends-calling-pip-title"
		}),
		Timer = 0
	}

	local v27 = if v8 ~= nil then React.createElement(text, {
		LayoutOrder = 2,
		Text = v8,
		tag = "auto-xy text-body-medium content-default",
		testId = "friends-calling-pip-timer"
	}) else nil
	v23.Timer = v27
	children3.Content = createElement5(content, nil, {
		Titles = createElement6(view, { tag = "col align-x-center auto-xy" }, v23)
	})

	children3.Trailing = React.createElement(headerBar.Trailing, nil, {
		Spacer = React.createElement(view, { tag = "size-1000-1000" })
	})
	local children2 = {
		Header = createElement3(view, {
			LayoutOrder = 1,
			ref = passInputThrough,
			tag = "size-full-0 auto-y"
		}, {
			Bar = createElement4(
				root,
				{ hasBackground = false, testId = "friends-calling-pip-header" },
				children3
			)
		}),
		Body = 0,
		Actions = 0
	}

	local createElement8 = React.createElement

	local v31 = if participant ~= nil then React.createElement(CallParticipantCard, {
		userId = participant.userId,
		name = participant.name,
		statusText = participant.statusText,
		isMuted = participant.isMuted,
		isSpeaking = participant.isSpeaking,
		isDimmed = participant.isDimmed,
		showStatusAnimation = participant.showStatusAnimation,
		testId = "friends-calling-pip-player-card"
	}) else nil
	children2.Body = createElement8(
		view,
		{
			LayoutOrder = 2,
			ref = passInputThrough,
			tag = "fill size-full-0 padding-x-xlarge padding-bottom-xxlarge"
		},
		{ PlayerCard = v31 }
	)

	local createElement9 = React.createElement

	local createElement10 = React.createElement

	local v37 = if props.onOpenChat then React.createElement(iconButton, {
		LayoutOrder = 1,
		icon = iconName.SpeechBubbleAlignCenter,
		isCircular = true,
		onActivated = props.onOpenChat,
		size = inputSize.Large,
		testId = "friends-calling-pip-message"
	}) else nil

	local createElement11 = React.createElement

	local v40 = if v7 then iconName.HeadphonesSlash else iconName.Headphones
	local children4 = {
		Message = v37,
		Speaker = createElement11(iconButton, {
			LayoutOrder = 2,
			icon = v40,
			isCircular = true,
			onActivated = function()
				props.onToggleConversationAudio(not v7)
			end,
			size = inputSize.Large,
			testId = "friends-calling-pip-speaker"
		}),
		Microphone = 0,
		EndCall = 0
	}

	local createElement12 = React.createElement

	local v43 = if v6 then iconName.MicrophoneSlash else iconName.Microphone
	children4.Microphone = createElement12(iconButton, {
		LayoutOrder = 3,
		icon = v43,
		isCircular = true,
		onActivated = function()
			props.onToggleMicrophone(not v6)
		end,
		size = inputSize.Large,
		testId = "friends-calling-pip-microphone"
	})

	children4.EndCall = React.createElement(
		view,
		{
			LayoutOrder = 4,
			onActivated = props.onEndCall,
			tag = "align-x-center align-y-center size-1200-1200 radius-circle bg-system-alert",
			testId = "friends-calling-pip-end-call"
		},
		{
			Icon = React.createElement(icon, {
				name = iconName.X,
				ref = passInputThrough,
				size = iconSize.Medium,
				style = v5.Color.Extended.White.White_100
			})
		}
	)
	children2.Actions = createElement9(
		view,
		{ LayoutOrder = 3, tag = "auto-xy padding-x-xlarge padding-bottom-xlarge" },
		{
			Pill = createElement10(
				view,
				{
					tag = "row align-y-center gap-medium auto-xy padding-medium radius-circle bg-over-media-0"
				},
				children4
			)
		}
	)
	return createElement(view, v12, {
		Stack = createElement2(view, v14, children2),
		Collapse = React.createElement(iconButton, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = v9,
			ZIndex = 2,
			icon = iconName.TwoArrowsToCenter,
			onActivated = props.onCollapse
		})
	})
end

return ExpandedCallOverlay
