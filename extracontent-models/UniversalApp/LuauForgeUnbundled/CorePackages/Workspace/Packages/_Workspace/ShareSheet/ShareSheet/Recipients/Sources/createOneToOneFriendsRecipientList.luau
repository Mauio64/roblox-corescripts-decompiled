local DataHydrationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/DataHydration/DataHydrationUtils")
local Friends = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/DataHydration/Friends")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/Signals")
local ListRecipientsStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Recipients/ListRecipientsStatus")
local ShareSheetConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/ShareSheetConstants")
require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Types")
local createFriendRecipientList = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Recipients/Sources/createFriendRecipientList")

local function createFriendsSearchRecipientList(p2)
	local localPlayerUserId = DataHydrationUtils.getLocalPlayerUserId()
	local signal, v5 = Signals.createSignal({
		userIds = {},
		status = ListRecipientsStatus.Loading,
		isFetchingNextPage = false
	})

	local function fetchPage(p3)
		local v6 = signal(false)
		local v8 = {
			userIds = v6.userIds,
			status = 0,
			nextPageToken = 0,
			isFetchingNextPage = 0
		}
		local v9 = if p3 or #v6.userIds > 0 then ListRecipientsStatus.Ready else ListRecipientsStatus.Loading
		v8.status = v9

		v8.nextPageToken = v6.nextPageToken
		v8.isFetchingNextPage = p3 ~= nil
		v5(v8)

		Friends.Requests.SearchFriendsByQuery(localPlayerUserId, {
			query = p2,
			limit = ShareSheetConstants.FIntShareSheetFriendsSearchPageSize,
			cursor = p3
		}):andThen(function(p4)
			local ids = not p3 and {} or table.clone(signal(false).userIds)

			local set = {}

			for k, v10 in ids do
				set[v10] = true
			end

			if p4 and p4.PageItems then
				for k, pageItem in p4.PageItems do
					local id = tostring(pageItem.id)

					if id == "-1" or set[id] then
						continue
					end

					set[id] = true
					table.insert(ids, id)
				end
			end

			local nextCursor = if p4 then p4.NextCursor else nil
			local v11 = {
				userIds = ids,
				status = ListRecipientsStatus.Ready,
				nextPageToken = 0,
				isFetchingNextPage = false
			}

			if nextCursor == "" then
				nextCursor = nil
			end

			v11.nextPageToken = nextCursor
			v5(v11)
		end):catch(function()
			local v10 = signal(false)
			v5({
				userIds = v10.userIds,
				status = ListRecipientsStatus.Failed,
				nextPageToken = v10.nextPageToken,
				isFetchingNextPage = false
			})
		end)
	end

	return createFriendRecipientList({
		getPage = signal,
		fetchNextPage = function()
			fetchPage(signal(false).nextPageToken)
		end,
		refresh = function()
			fetchPage(nil)
		end
	})
end

local function createOneToOneFriendsRecipientList()
	local v5 = Friends.FriendsStore.get()
	local allFriends = v5.GetAllFriends()
	local allFriendsStatus = v5.GetAllFriendsStatus()

	return createFriendRecipientList({
		getPage = Signals.createComputed(function(p2)
			local v6 = allFriends(p2)
			local v7 = allFriendsStatus(p2)
			local v8 = v7 == "Failed"
			local ids = {}

			if v6 ~= nil then
				for k, friend in v6.friends do
					if friend.id ~= "-1" then
						table.insert(ids, friend.id)
					end
				end
			end

			local v10 = if v8 then ListRecipientsStatus.Failed elseif v6 == nil then ListRecipientsStatus.Loading else ListRecipientsStatus.Ready
			local v11 = if v6 ~= nil and not not v6.hasMore then v6.nextCursor else nil
			return {
				userIds = ids,
				status = v10,
				nextPageToken = v11,
				isFetchingNextPage = v6 ~= nil and v7 == "NotReady"
			}
		end),
		fetchNextPage = v5.FetchMoreFriends,
		refresh = function() end,
		search = createFriendsSearchRecipientList
	})
end

return createOneToOneFriendsRecipientList
