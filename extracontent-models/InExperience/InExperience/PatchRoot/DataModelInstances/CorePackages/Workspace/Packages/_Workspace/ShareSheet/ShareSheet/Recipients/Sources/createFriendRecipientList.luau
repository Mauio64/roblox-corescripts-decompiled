local ShareSheet = script:FindFirstAncestor("ShareSheet")
local parent = ShareSheet.Parent

local Signals = require(parent.Signals)
local Recipient = require(ShareSheet.Recipients.Recipient)
require(ShareSheet.Types)

local function validateUserId(userId: string) -- 1 equivalent call inferred from this helper
	if (tonumber(userId) or 0) <= 0 then
		error(`Friends returned an invalid user id: {userId}`)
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
	local v = {}

	local computed = Signals.createComputed(function(p)
		local userIdSet = {}
		local result = {}

		for _, userId in data.getPage(p).userIds do
			validateUserId(userId) -- inferred equivalent call

			if userIdSet[userId] then
				error(`Duplicate user id in the friends page: {userId}`)
			end

			userIdSet[userId] = true
			local v2 = v[userId] or Recipient.fromUserId(userId)
			v[userId] = v2
			table.insert(result, v2)
		end

		return result
	end, areSameRecipients)

	local getResult = Signals.createComputed(function(p)
		local page = data.getPage(p)
		return {
			recipients = computed(p),
			status = page.status,
			nextPageToken = page.nextPageToken,
			isFetchingNextPage = page.isFetchingNextPage
		}
	end)

	return {
		getResult = getResult,
		refresh = data.refresh,
		search = data.search,
		loadMore = function(p: string)
			local v2 = getResult(false)

			if v2.nextPageToken == p and not v2.isFetchingNextPage then
				data.fetchNextPage()
			end
		end
	}
end

return createFriendRecipientList
