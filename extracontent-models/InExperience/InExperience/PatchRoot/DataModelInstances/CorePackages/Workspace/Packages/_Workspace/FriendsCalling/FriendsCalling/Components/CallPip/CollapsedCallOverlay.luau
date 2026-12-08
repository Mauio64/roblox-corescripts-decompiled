local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local ParticipantAvatar = require(FriendsCalling.Components.CallParticipant.ParticipantAvatar)
local RingingIndicator = require(FriendsCalling.Components.CallParticipant.RingingIndicator)
require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local AvatarSize = Foundation.Enums.AvatarSize
local IconName = Foundation.Enums.IconName
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View

local function CollapsedCallOverlay(props)
	local participant = props.participant
	local v

	if participant == nil then
		v = props.isRinging
	else
		v = participant.showStatusAnimation
	end

	local selfParticipant = props.selfParticipant
	local v2

	if selfParticipant == nil then
		v2 = false
	else
		v2 = selfParticipant.status == FriendsCallingParticipantStatus.Muted
	end

	local v3 = props.callVolume == 0
	local createElement = React.createElement
	local v4 = {
		ref = props.onDragInputTarget,
		tag = "col align-x-center align-y-center gap-small size-full padding-medium stroke-standard stroke-default radius-large clip bg-surface-200",
		testId = "friends-calling-pip-drag-target"
	}

	local createElement2 = React.createElement
	local v6 = { LayoutOrder = 1, ref = passInputThrough, Size = UDim2.fromOffset(70, 70) }
	local content

	if v then
		content = React.createElement(
			View,
			{
				tag = "row align-y-center gap-xsmall auto-xy position-center-center anchor-center-center"
			},
			{
				Status = React.createElement(Text, {
					LayoutOrder = 1,
					Text = participant == nil and "Ringing" or participant.statusText or "",
					tag = "auto-xy text-body-medium text-align-x-center content-default",
					testId = "friends-calling-pip-ringing"
				}),
				Animation = React.createElement(RingingIndicator, {
					LayoutOrder = 2,
					testId = "friends-calling-participant-activity"
				})
			}
		)
	elseif participant ~= nil then
		content = React.createElement(ParticipantAvatar, {
			avatarSize = AvatarSize.XLarge,
			isDimmed = participant.isDimmed,
			isSpeaking = participant.isSpeaking,
			ringSize = 70,
			userId = participant.userId
		})
	end

	local v5 = {
		Avatar = createElement2(View, v6, { Content = content }),
		Actions = 0
	}
	local actions

	if not v then
		local createElement3 = React.createElement

		local createElement4 = React.createElement
		local icon

		if v3 then
			icon = IconName.HeadphonesSlash
		else
			icon = IconName.Headphones
		end

		local children = {
			Speaker = createElement4(IconButton, {
				LayoutOrder = 1,
				icon = icon,
				isCircular = true,
				onActivated = function()
					props.onToggleConversationAudio(not v3)
				end,
				size = InputSize.Medium,
				testId = "friends-calling-pip-speaker"
			}),
			Microphone = 0
		}

		local createElement5 = React.createElement
		local icon2

		if v2 then
			icon2 = IconName.MicrophoneSlash
		else
			icon2 = IconName.Microphone
		end

		children.Microphone = createElement5(IconButton, {
			LayoutOrder = 2,
			icon = icon2,
			isCircular = true,
			onActivated = function()
				props.onToggleMicrophone(not v2)
			end,
			size = InputSize.Medium,
			testId = "friends-calling-pip-microphone"
		})
		actions = createElement3(
			View,
			{
				LayoutOrder = 2,
				tag = "row align-x-center align-y-center gap-xsmall auto-xy padding-xsmall radius-circle bg-over-media-300"
			},
			children
		)
	end

	v5.Actions = actions
	return createElement(View, v4, v5)
end

return CollapsedCallOverlay
