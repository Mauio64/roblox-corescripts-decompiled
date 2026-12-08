local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Foundation")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SignalsReact")
local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/UserProfiles")

local accessoryType = Foundation.Enums.AccessoryType
local buttonVariant = Foundation.Enums.ButtonVariant
local dialog = Foundation.Dialog
local list = Foundation.List
local orientation = Foundation.Enums.Orientation

local userProfileStore = UserProfiles.Stores.UserProfileStore

local function CallDetailsDialog(props)
	local v5 = React.useMemo(function()
		local namesByUserIds = userProfileStore.get().fetchNamesByUserIds(props.participantIds)
		return Signals.createComputed(function(p2)
			local result = {}

			for k, v6 in namesByUserIds(p2).data do
				result[v6.userId] = v6.names.getCombinedName(p2)
			end

			return result
		end)
	end, { props.participantIds })
	local v6 = SignalsReact.useSignalState(v5)

	local children = {}

	for k, participantId in props.participantIds do
		children[participantId] = React.createElement(list.Item, {
			LayoutOrder = k,
			leading = { type = accessoryType.Avatar, userId = tonumber(participantId) },
			title = v6[participantId]
		})
	end

	local v7 = v6[props.participantIds[1]]

	local createElement = React.createElement
	local root = dialog.Root
	local v8 = { disablePortal = false, hasBackdrop = true, onClose = props.onClose }
	local v9 = {
		Title = React.createElement(dialog.Title, {
			text = (not props.isIncoming or v7 == nil) and "Call details" or `{v7} is calling you`
		}),
		Content = React.createElement(dialog.Content, { LayoutOrder = 2 }, {
			Participants = React.createElement(list.Root, {
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false }
			}, children)
		}),
		Actions = 0
	}

	local createElement2 = React.createElement
	local actions = dialog.Actions
	local v10 = { LayoutOrder = 3, orientation = orientation.Vertical, actions = 0 }
	local v11 = if props.isIncoming then {
		{
			text = "Accept",
			variant = buttonVariant.Emphasis,
			onActivated = props.onAccept
		},
		{
			text = "Decline",
			variant = buttonVariant.Standard,
			onActivated = props.onDecline
		}
	} else {
		{ text = "Call", variant = buttonVariant.Emphasis, onActivated = props.onCall }
	}
	v10.actions = v11
	v9.Actions = createElement2(actions, v10)
	return createElement(root, v8, v9)
end

return CallDetailsDialog
