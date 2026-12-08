local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallParticipant/CallParticipantCard")
local ParticipantAvatar = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallParticipant/ParticipantAvatar")
local RingingIndicator = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallParticipant/RingingIndicator")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local passInputThrough = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/passInputThrough")

local friendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local avatarSize = Foundation.Enums.AvatarSize
local iconName = Foundation.Enums.IconName
local iconButton = Foundation.IconButton
local inputSize = Foundation.Enums.InputSize
local text = Foundation.Text
local view = Foundation.View

local function CollapsedCallOverlay(props)
	local participant = props.participant
	local v5 = if participant == nil then props.isRinging else participant.showStatusAnimation
	local selfParticipant = props.selfParticipant
	local v6

	if selfParticipant == nil then
		v6 = false
	else
		v6 = selfParticipant.status == friendsCallingParticipantStatus.Muted
	end

	local v7 = props.callVolume == 0
	local createElement = React.createElement
	local v9 = {
		ref = props.onDragInputTarget,
		tag = "col align-x-center align-y-center gap-small size-full padding-medium stroke-standard stroke-default radius-large clip bg-surface-200",
		testId = "friends-calling-pip-drag-target"
	}

	local createElement2 = React.createElement
	local v12 = { LayoutOrder = 1, ref = passInputThrough, Size = UDim2.fromOffset(70, 70) }
	local v14

	if v5 then
		v14 = React.createElement(
			view,
			{
				tag = "row align-y-center gap-xsmall auto-xy position-center-center anchor-center-center"
			},
			{
				Status = React.createElement(text, {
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
		v14 = React.createElement(ParticipantAvatar, {
			avatarSize = avatarSize.XLarge,
			isDimmed = participant.isDimmed,
			isSpeaking = participant.isSpeaking,
			ringSize = 70,
			userId = participant.userId
		})
	end

	local v10 = {
		Avatar = createElement2(view, v12, { Content = v14 }),
		Actions = 0
	}
	local v15

	if not v5 then
		local createElement3 = React.createElement

		local createElement4 = React.createElement

		local v20 = if v7 then iconName.HeadphonesSlash else iconName.Headphones
		local children = {
			Speaker = createElement4(iconButton, {
				LayoutOrder = 1,
				icon = v20,
				isCircular = true,
				onActivated = function()
					props.onToggleConversationAudio(not v7)
				end,
				size = inputSize.Medium,
				testId = "friends-calling-pip-speaker"
			}),
			Microphone = 0
		}

		local createElement5 = React.createElement

		local v23 = if v6 then iconName.MicrophoneSlash else iconName.Microphone
		children.Microphone = createElement5(iconButton, {
			LayoutOrder = 2,
			icon = v23,
			isCircular = true,
			onActivated = function()
				props.onToggleMicrophone(not v6)
			end,
			size = inputSize.Medium,
			testId = "friends-calling-pip-microphone"
		})
		v15 = createElement3(
			view,
			{
				LayoutOrder = 2,
				tag = "row align-x-center align-y-center gap-xsmall auto-xy padding-xsmall radius-circle bg-over-media-300"
			},
			children
		)
	end

	v10.Actions = v15
	return createElement(view, v9, v10)
end

return CollapsedCallOverlay
