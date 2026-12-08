local parent = script:FindFirstAncestor("SocialCards").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local UserProfiles = require(parent.UserProfiles)

local AccessoryType = Foundation.Enums.AccessoryType
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local List = Foundation.List
local Orientation = Foundation.Enums.Orientation

local UserProfileStore = UserProfiles.Stores.UserProfileStore

local function CallDetailsDialog(props)
	local v = React.useMemo(function()
		local namesByUserIds = UserProfileStore.get().fetchNamesByUserIds(props.participantIds)
		return Signals.createComputed(function(p)
			local result = {}

			for _, v in namesByUserIds(p).data do
				result[v.userId] = v.names.getCombinedName(p)
			end

			return result
		end)
	end, { props.participantIds })
	local v2 = SignalsReact.useSignalState(v)

	local children = {}

	for k, participantId in props.participantIds do
		children[participantId] = React.createElement(List.Item, {
			LayoutOrder = k,
			leading = { type = AccessoryType.Avatar, userId = tonumber(participantId) },
			title = v2[participantId]
		})
	end

	local v3 = v2[props.participantIds[1]]

	local createElement = React.createElement
	local root = Dialog.Root
	local v4 = { disablePortal = false, hasBackdrop = true, onClose = props.onClose }
	local v5 = {
		Title = React.createElement(Dialog.Title, {
			text = (not props.isIncoming or v3 == nil) and "Call details" or `{v3} is calling you`
		}),
		Content = React.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Participants = React.createElement(List.Root, {
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false }
			}, children)
		}),
		Actions = 0
	}

	local createElement2 = React.createElement
	local actions = Dialog.Actions
	local v6 = { LayoutOrder = 3, orientation = Orientation.Vertical, actions = 0 }
	local actions2

	if props.isIncoming then
		actions2 = {
			{ text = "Accept", variant = ButtonVariant.Emphasis, onActivated = props.onAccept },
			{ text = "Decline", variant = ButtonVariant.Standard, onActivated = props.onDecline }
		}
	else
		actions2 = {
			{ text = "Call", variant = ButtonVariant.Emphasis, onActivated = props.onCall }
		}
	end

	v6.actions = actions2
	v5.Actions = createElement2(actions, v6)
	return createElement(root, v4, v5)
end

return CallDetailsDialog
