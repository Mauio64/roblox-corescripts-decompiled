local parent = script:FindFirstAncestor("GameInvite").Parent

require(parent.Signals)

local function getInviteFriendsIntegrationId() -- 3 equivalent calls inferred from this helper
	local Constants = require(parent.InExperienceSideSheetStore.Constants)
	return Constants.IntegrationIds.InviteFriends
end

local function getSideSheetStore() -- 2 equivalent calls inferred from this helper
	local GetSideSheetStore = require(parent.InExperienceSideSheetStore.GetSideSheetStore)
	return GetSideSheetStore(false)
end

local function isInviteFriendsClaimedBesideSideSheet(): boolean -- 1 equivalent call inferred from this helper
	return getSideSheetStore().getWindowShownBesideSideSheet(false) == getInviteFriendsIntegrationId() -- inferred equivalent call
end

local InviteFriendsBesideSideSheet = {}

function InviteFriendsBesideSideSheet.getInviteFriendsAreaBesideSideSheet(p)
	local getClaimedWindowAreaBesideSideSheet = require(parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)
	return getClaimedWindowAreaBesideSideSheet(getInviteFriendsIntegrationId(), p) -- inferred equivalent call
end

InviteFriendsBesideSideSheet.isInviteFriendsClaimedBesideSideSheet = isInviteFriendsClaimedBesideSideSheet

function InviteFriendsBesideSideSheet.releaseInviteFriendsBesideSideSheet()
	local AnalyticsConstants = require(parent.InExperienceSideSheetStore.AnalyticsConstants)
	local inviteClosed = AnalyticsConstants.Source.InviteClosed
	local releaseWindowBesideSideSheet = require(parent.InExperienceSideSheetStore.releaseWindowBesideSideSheet)
	releaseWindowBesideSideSheet(getInviteFriendsIntegrationId(), inviteClosed) -- inferred equivalent call
end

function InviteFriendsBesideSideSheet.dropInviteFriendsClaimBesideSideSheet()
	if isInviteFriendsClaimedBesideSideSheet() then -- inferred equivalent call
		getSideSheetStore().setWindowShownBesideSideSheet(nil) -- inferred equivalent call
	end
end

return InviteFriendsBesideSideSheet
