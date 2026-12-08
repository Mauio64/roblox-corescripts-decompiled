local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local React = require(parent.React)
local DataHydration = require(parent.DataHydration)
local Localization = require(parent.Localization)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local ConversationListTrailingItems = require(parent.AppChat.ConversationListTrailingItems)

require(script.Parent.SuggestedUserTypes)
local useFriendRequestSuggestions = require(script.Parent.useFriendRequestSuggestions)
local useInServerSuggestions = require(script.Parent.useInServerSuggestions)
local useIsUnderFriendCountThreshold = require(script.Parent.useIsUnderFriendCountThreshold)

local FIntFriendsChatSuggestedUsersFriendRequestCap = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendRequestCap)
local FIntFriendsChatSuggestedUsersInServerCap = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersInServerCap)

local useLocalization = Localization.Hooks.useLocalization

local v = { sectionHeader = "Feature.AddFriends.Heading.AddFriends" }

local v2 = { skipFetch = true }

local frozen = table.freeze({})

local function isSameUserIdSet(items, items2): boolean
	for k in items do
		if not items2[k] then
			return false
		end
	end

	for k in items2 do
		if not items[k] then
			return false
		end
	end

	return true
end

local function useFriendUserIds(list)
	local v3 = { (table.concat(list, ",")) }
	local v4 = React.useMemo(function()
		local v4 = DataHydration.Friends.FriendsStore.get()
		return Signals.createComputed(function(p)
			local result = {}

			for _, item in list do
				if v4.GetFriendshipStatus(item, v2).data(p) ~= Enum.FriendStatus.Friend then
					continue
				end

				result[item] = true
			end

			return result
		end, isSameUserIdSet)
	end, v3)

	return SignalsReact.useSignalState(v4)
end

local function useUserIdsSeenSinceMount(senderUserIds)
	local ref = React.useRef({})
	local ref2 = React.useRef({})
	local v3 = false

	for _, item in senderUserIds do
		if ref.current[item] then
			continue
		end

		ref.current[item] = true
		v3 = true
	end

	if not v3 then
		return ref2.current
	end

	local current = {}

	for k in ref.current do
		table.insert(current, k)
	end

	table.sort(current)
	ref2.current = current

	return ref2.current
end

local function getSortedUserIds(items)
	local userIdSet = {}

	for _, item in items do
		for _, v3 in item do
			userIdSet[v3.userId] = true
		end
	end

	local sortedUserIds = {}

	for k in userIdSet do
		table.insert(sortedUserIds, k)
	end

	table.sort(sortedUserIds)
	return sortedUserIds
end

local function keepShownItemsInPlace(items, items2, p, value: number?)
	local v3 = {}
	local v4 = value or 1e999

	for _, item in items do
		v3[item.userId] = item
	end

	local count = 0
	local result = {}
	local userIdSet = {}

	for _, item in items2 do
		local v5 = v3[item.userId]

		if v5 and count < v4 then
			count += 1
			table.insert(result, v5)
			userIdSet[item.userId] = true
		elseif p[item.userId] then
			table.insert(result, item)
			userIdSet[item.userId] = true
		end
	end

	for _, item in items do
		if v4 <= count then
			break
		end

		if userIdSet[item.userId] then
			continue
		end

		count += 1
		table.insert(result, item)
	end

	return result
end

local function toSourceItems(userIds)
	local sourceItems = {}

	for _, item in userIds do
		table.insert(sourceItems, { userId = item })
	end

	return sourceItems
end

local function appendSuggestedUsers(list, set, items, source)
	local result = {}

	for _, item in items do
		if set[item.userId] then
			continue
		end

		set[item.userId] = true
		table.insert(result, item)
		table.insert(
			list,
			ConversationListTrailingItems.suggestedUser({
				userId = item.userId,
				source = source,
				request = item.request
			})
		)
	end

	return result
end

local function useSuggestedUserItems(p)
	local v3 = useLocalization(v)
	local v4 = useIsUnderFriendCountThreshold()

	local ref = React.useRef(false)
	local current = ref.current or v4

	local v5 = useFriendRequestSuggestions(FIntFriendsChatSuggestedUsersFriendRequestCap, current)
	local v6 = useUserIdsSeenSinceMount(v5.senderUserIds)
	local v7 = useInServerSuggestions(v6, current)
	local v8 = React.useMemo(function()
		return toSourceItems(v7.userIds)
	end, { v7.userIds })

	local ref2 = React.useRef({ friendRequest = {}, inServer = {} })
	local v9 = useFriendUserIds(getSortedUserIds({
		ref2.current.friendRequest,
		ref2.current.inServer,
		v5.items,
		v8
	}))

	local v10 = current and p.hasFetchedAllConversations and not p.isSearchActive
	local isLoading = v5.isLoading or v7.isLoading
	local v11 = isLoading and not ref.current

	local sectionHeader = v3.sectionHeader
	local v12 = React.useMemo(function()
		if not v10 then
			return { items = frozen }
		end

		if v11 then
			local items = { ConversationListTrailingItems.sectionHeader("suggestedUsers", sectionHeader) }

			table.insert(items, ConversationListTrailingItems.suggestedUserPlaceholder(1))
			table.insert(items, ConversationListTrailingItems.suggestedUserPlaceholder(2))

			return { items = items }
		else
			if isLoading then
				return { items = frozen }
			end

			local current2 = ref2.current
			local items = {}
			local set = {}
			local friendRequest = appendSuggestedUsers(
				items,
				set,
				keepShownItemsInPlace(v5.items, current2.friendRequest, v9),
				"friendRequest"
			)

			for _, v12 in v6 do
				set[v12] = true
			end

			local shown = {
				friendRequest = friendRequest,
				inServer = appendSuggestedUsers(
					items,
					set,
					keepShownItemsInPlace(v8, current2.inServer, v9, FIntFriendsChatSuggestedUsersInServerCap),
					"inServer"
				)
			}

			if #items == 0 then
				return { items = frozen, shown = shown }
			end

			table.insert(items, 1, ConversationListTrailingItems.sectionHeader("suggestedUsers", sectionHeader))
			return { items = items, shown = shown }
		end
	end, { v10, isLoading, v11, v5, v6, v8, v9, sectionHeader })

	React.useLayoutEffect(function()
		local shown = v12.shown

		if shown == nil then
			return
		end

		ref2.current = shown

		if #v12.items > 0 then
			ref.current = true
		end
	end, { v12 })

	local items = v12.items
	local hasNewFriend = false

	for _, item in items do
		if item.kind == "suggestedUser" and v9[item.userId] then
			hasNewFriend = true
			break
		end
	end

	return React.useMemo(function()
		return { items = items, hasNewFriend = hasNewFriend }
	end, { items, hasNewFriend })
end

return useSuggestedUserItems
