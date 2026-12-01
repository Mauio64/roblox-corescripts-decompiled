local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/Signals")
local Recipient = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Recipients/Recipient")
require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Types")

local function validateUserId(p2)
	if (tonumber(p2) or 0) <= 0 then
		error(`Friends returned an invalid user id: {p2}`)
	end
end

local function areSameRecipients(list, list2): boolean
	if #list ~= #list2 then
		return false
	end

	for k, item in list do
		if list2[k] ~= item then
			return false
		end
	end

	return true
end

local function createFriendRecipientList(data)
	local v5 = {}

	local computed = Signals.createComputed(function(p2)
		local userIdSet = {}
		local result = {}

		for k, userId in data.getPage(p2).userIds do
			if (tonumber(userId) or 0) <= 0 then
				error(`Friends returned an invalid user id: {userId}`)
			end

			if userIdSet[userId] then
				error(`Duplicate user id in the friends page: {userId}`)
			end

			userIdSet[userId] = true
			local v6 = v5[userId] or Recipient.fromUserId(userId)
			v5[userId] = v6
			table.insert(result, v6)
		end

		return result
	end, areSameRecipients)

	local computed2 = Signals.createComputed(function(p2)
		local page = data.getPage(p2)
		return {
			recipients = computed(p2),
			status = page.status,
			nextPageToken = page.nextPageToken,
			isFetchingNextPage = page.isFetchingNextPage
		}
	end)

	return {
		getResult = computed2,
		refresh = data.refresh,
		search = data.search,
		loadMore = function(p2)
			local v6 = computed2(false)

			if v6.nextPageToken == p2 and not v6.isFetchingNextPage then
				data.fetchNextPage()
			end
		end
	}
end

return createFriendRecipientList
