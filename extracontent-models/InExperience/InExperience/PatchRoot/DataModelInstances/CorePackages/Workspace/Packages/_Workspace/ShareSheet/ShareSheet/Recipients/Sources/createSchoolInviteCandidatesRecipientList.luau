local ShareSheet = script:FindFirstAncestor("ShareSheet")
local parent = ShareSheet.Parent

local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore
local SchoolInviteCandidates = require(parent.SchoolInviteCandidates)
local Signals = require(parent.Signals)
local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)
require(ShareSheet.Types)
local createFriendRecipientList = require(script.Parent.createFriendRecipientList)

local function createSchoolInviteCandidatesRecipientList()
	local currentUserId = localUserIdStore.getCurrentUserId(false)
	assert(currentUserId ~= "", "School invite candidates require a local user id")
	local inviteCandidatesStore = SchoolInviteCandidates.getInviteCandidatesStore(false)
	local inviteCandidates = inviteCandidatesStore.getInviteCandidates(currentUserId)

	return createFriendRecipientList({
		getPage = Signals.createComputed(function(p)
			local data = inviteCandidates.data(p)
			local userIds = {}

			if data ~= nil then
				for _, v in data do
					table.insert(userIds, v.userId)
				end
			end

			local status

			if inviteCandidates.status(p) == "Failed" then
				status = ListRecipientsStatus.Failed
			elseif data == nil then
				status = ListRecipientsStatus.Loading
			else
				status = ListRecipientsStatus.Ready
			end

			return {
				userIds = userIds,
				status = status,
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
