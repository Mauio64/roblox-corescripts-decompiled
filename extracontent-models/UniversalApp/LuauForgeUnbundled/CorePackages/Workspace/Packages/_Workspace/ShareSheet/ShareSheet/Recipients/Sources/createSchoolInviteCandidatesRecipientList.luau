local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/LocalUserIdStore").LocalUserIdStore
local SchoolInviteCandidates = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/SchoolInviteCandidates")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/Signals")
local ListRecipientsStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Recipients/ListRecipientsStatus")
require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Types")
local createFriendRecipientList = require("@game/CorePackages/Workspace/Packages/_Workspace/ShareSheet/ShareSheet/Recipients/Sources/createFriendRecipientList")

local function createSchoolInviteCandidatesRecipientList()
	local currentUserId = localUserIdStore.getCurrentUserId(false)
	assert(currentUserId ~= "", "School invite candidates require a local user id")
	local inviteCandidatesStore = SchoolInviteCandidates.getInviteCandidatesStore(false)
	local inviteCandidates = inviteCandidatesStore.getInviteCandidates(currentUserId)

	return createFriendRecipientList({
		getPage = Signals.createComputed(function(p2)
			local data = inviteCandidates.data(p2)
			local userIds = {}

			if data ~= nil then
				for k, v5 in data do
					table.insert(userIds, v5.userId)
				end
			end

			local v6

			if inviteCandidates.status(p2) == "Failed" then
				v6 = ListRecipientsStatus.Failed
			else
				v6 = if data == nil then ListRecipientsStatus.Loading else ListRecipientsStatus.Ready
			end

			return {
				userIds = userIds,
				status = v6,
				nextPageToken = nil,
				isFetchingNextPage = false
			}
		end),
		fetchNextPage = function() end,
		refresh = function()
			inviteCandidatesStore.getInviteCandidates(currentUserId)
		end
	})
end

return createSchoolInviteCandidatesRecipientList
