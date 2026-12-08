local parent = script:FindFirstAncestor("FriendRequests").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local Foundation = require(parent.Foundation)
local UserList = require(parent.UserList)
local DataHydration = require(parent.DataHydration)
local FriendsRequests = require(parent.DataHydration.FriendsRequests)

local removeAcceptedFriendRequest = require(script.Parent.removeAcceptedFriendRequest)
local useFriendRequestContextInfoSource = require(script.Parent.useFriendRequestContextInfoSource)

local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = UserList.Enums.ButtonTypes
local ClientCtaActions = UserList.Enums.ClientCtaActions
local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize

local v = { skipFetch = true }

local computed = Signals.createComputed(function(): nil
	return nil
end)

local function NOOP() end

local function useFriendshipStatus(id: string)
	local v2 = React.useMemo(function()
		return DataHydration.Friends.FriendsStore.get().GetFriendshipStatus(id, v)
	end, { id })
	local useSignalState = SignalsReact.useSignalState
	local v3 = if v2 then v2.data else computed
	return useSignalState(v3)
end

local function usePresence(id: string, flag: boolean)
	local v2 = React.useMemo(function()
		if flag then
			return nil
		end

		return (DataHydration.Presence.PresenceStore.get().GetPresenceByUserId(id))
	end, { id, flag })

	local useSignalState = SignalsReact.useSignalState
	local v3 = if v2 then v2.data else computed
	local v4 = useSignalState(v3)
	return if v4 then v4.userPresenceType else nil
end

local function useAcceptedCtaAction(acceptedCta) -- 1 equivalent call inferred from this helper
	return React.useMemo(function()
		if acceptedCta == nil then
			return nil
		end

		return {
			type = acceptedCta.type,
			variant = ButtonVariant.Standard,
			onActivated = acceptedCta.onActivated or NOOP,
			isDisabled = acceptedCta.onActivated == nil or nil,
			minWidth = UserList.DefaultPrimaryCtaMinWidth,
			maxWidth = UserList.DefaultPrimaryCtaMaxWidth
		}
	end, { acceptedCta })
end

local function FriendRequestRow(props)
	local request = props.request
	local id = request.id

	local v2 = useFriendshipStatus(id)
	local presence = usePresence(id, props.hidePresence == true)
	local primaryCta = useAcceptedCtaAction(props.acceptedCta) -- inferred equivalent call
	local contextualInfoSource = useFriendRequestContextInfoSource(request, v2)

	local onClientActionSuccess = React.useCallback(function(p)
		if p == ClientCtaActions.AcceptFriendRequest then
			removeAcceptedFriendRequest(id)
		elseif p == ClientCtaActions.DeclineFriendRequest then
			FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(id)
		end
	end, { id })

	local v3 = v2 == nil or v2 == Enum.FriendStatus.FriendRequestReceived
	local v4 = v2 == Enum.FriendStatus.Friend

	if not (v3 or v4 and primaryCta) then
		return nil
	end

	local createElement = React.createElement
	local userRow = UserList.UserRow
	local v5 = {
		entityId = id,
		layoutMode = RowLayoutMode.Wide,
		rowSize = props.rowSize,
		layoutOrder = props.layoutOrder,
		onActivated = props.onActivated,
		primaryClientAction = 0,
		secondaryClientAction = 0,
		primaryCta = 0,
		onClientActionSuccess = 0,
		contextualInfoSource = 0,
		showToast = 0,
		presence = 0,
		shouldShowNewIndicator = 0
	}
	local primaryClientAction

	if v3 then
		primaryClientAction = ClientCtaActions.AcceptFriendRequest
	end

	v5.primaryClientAction = primaryClientAction
	local secondaryClientAction

	if v3 and not props.hideDeclineCta then
		secondaryClientAction = ClientCtaActions.DeclineFriendRequest
	end

	v5.secondaryClientAction = secondaryClientAction

	if v3 then
		primaryCta = nil
	end

	v5.primaryCta = primaryCta
	v5.onClientActionSuccess = onClientActionSuccess
	v5.contextualInfoSource = contextualInfoSource
	v5.showToast = props.showToast
	v5.presence = presence
	v5.shouldShowNewIndicator = props.shouldShowNewIndicator == true and request.isUnseen == true
	return createElement(userRow, v5)
end

return React.memo(FriendRequestRow)
