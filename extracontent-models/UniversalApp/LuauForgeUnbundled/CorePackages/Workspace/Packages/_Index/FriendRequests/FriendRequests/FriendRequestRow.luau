local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/SignalsReact")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/Foundation")
local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/UserList")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendRequests/DataHydration")
local FriendsRequests = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/DataHydration/FriendsRequests")

local removeAcceptedFriendRequest = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/FriendRequests/removeAcceptedFriendRequest")
local useFriendRequestContextInfoSource = require("@game/CorePackages/Workspace/Packages/_Index/FriendRequests/FriendRequests/useFriendRequestContextInfoSource")

local buttonVariant = Foundation.Enums.ButtonVariant
local buttonTypes = UserList.Enums.ButtonTypes
local clientCtaActions = UserList.Enums.ClientCtaActions
local rowLayoutMode = UserList.Enums.RowLayoutMode
local rowSize = UserList.Enums.RowSize

local v5 = { skipFetch = true }

local computed = Signals.createComputed(function(): nil
	return nil
end)

local function NOOP() end

local function useFriendshipStatus(id)
	local v6 = React.useMemo(function()
		return DataHydration.Friends.FriendsStore.get().GetFriendshipStatus(id, v5)
	end, { id })
	local useSignalState = SignalsReact.useSignalState
	local v7 = if v6 then v6.data else computed
	return useSignalState(v7)
end

local function usePresence(id, p2)
	local v6 = React.useMemo(function()
		if p2 then
			return nil
		end

		return (DataHydration.Presence.PresenceStore.get().GetPresenceByUserId(id))
	end, { id, p2 })

	local useSignalState = SignalsReact.useSignalState
	local v7 = if v6 then v6.data else computed
	local v8 = useSignalState(v7)

	if v8 then
		return v8.userPresenceType
	end

	return nil
end

local function useAcceptedCtaAction(p2)
	return React.useMemo(function()
		if p2 == nil then
			return nil
		end

		return {
			type = p2.type,
			variant = buttonVariant.Standard,
			onActivated = p2.onActivated or NOOP,
			isDisabled = p2.onActivated == nil or nil,
			minWidth = UserList.DefaultPrimaryCtaMinWidth,
			maxWidth = UserList.DefaultPrimaryCtaMaxWidth
		}
	end, { p2 })
end

local function FriendRequestRow(props)
	local request = props.request
	local id = request.id

	local v6 = useFriendshipStatus(id)
	local v7 = usePresence(id, props.hidePresence == true)
	local acceptedCta = props.acceptedCta
	local v8 = React.useMemo(function()
		if acceptedCta == nil then
			return nil
		end

		return {
			type = acceptedCta.type,
			variant = buttonVariant.Standard,
			onActivated = acceptedCta.onActivated or NOOP,
			isDisabled = acceptedCta.onActivated == nil or nil,
			minWidth = UserList.DefaultPrimaryCtaMinWidth,
			maxWidth = UserList.DefaultPrimaryCtaMaxWidth
		}
	end, { acceptedCta })

	local v9 = useFriendRequestContextInfoSource(request, v6)

	local v10 = React.useCallback(function(p2)
		if p2 == clientCtaActions.AcceptFriendRequest then
			removeAcceptedFriendRequest(id)
		elseif p2 == clientCtaActions.DeclineFriendRequest then
			FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(id)
		end
	end, { id })

	local v11 = v6 == nil or v6 == Enum.FriendStatus.FriendRequestReceived
	local v12 = v6 == Enum.FriendStatus.Friend

	if not (v11 or v12 and v8) then
		return nil
	end

	local createElement = React.createElement
	local userRow = UserList.UserRow
	local v13 = {
		entityId = id,
		layoutMode = rowLayoutMode.Wide,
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
	local v14 = if v11 then clientCtaActions.AcceptFriendRequest else nil
	v13.primaryClientAction = v14
	local v15 = if v11 and not props.hideDeclineCta then clientCtaActions.DeclineFriendRequest else nil
	v13.secondaryClientAction = v15

	if v11 then
		v8 = nil
	end

	v13.primaryCta = v8
	v13.onClientActionSuccess = v10
	v13.contextualInfoSource = v9
	v13.showToast = props.showToast
	v13.presence = v7
	v13.shouldShowNewIndicator = props.shouldShowNewIndicator == true and request.isUnseen == true
	return createElement(userRow, v13)
end

return React.memo(FriendRequestRow)
