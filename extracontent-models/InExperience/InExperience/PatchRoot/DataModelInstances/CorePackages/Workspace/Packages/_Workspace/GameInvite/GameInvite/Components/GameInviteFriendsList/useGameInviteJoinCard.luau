local GameInvite = script:FindFirstAncestor("GameInvite")
local parent = GameInvite.Parent
local React = require(parent.React)
local DataHydration = require(parent.DataHydration)

local GameInviteLeaveServerConfirmation = require(script.Parent.GameInviteLeaveServerConfirmation)
local joinFriendFromExperience = require(script.Parent.joinFriendFromExperience)
local isInOtherServerOfThisExperience = require(GameInvite.utils.isInOtherServerOfThisExperience)
local isJoinVisible = require(GameInvite.utils.isJoinVisible)
local FFlagGameInviteHidePresenceInOtherExperience = require(GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience)
local NotificationsCommon = require(parent.NotificationsCommon)

local v = { skipFetch = true }

local function getInExperienceGameJoinCard() -- 1 equivalent call inferred from this helper
	local GameJoinCard = require(parent.GameJoinCard)
	return GameJoinCard.getInExperienceGameJoinCard()
end

local function useGameInviteJoinCard(p: string, p2: string)
	local state, setState = React.useState(nil)

	local open = React.useCallback(function(userId: string)
		local data = DataHydration.Presence.PresenceStore.get().GetPresenceByUserId(userId, v).data(false)

		if
			FFlagGameInviteHidePresenceInOtherExperience
			and NotificationsCommon.isGameInviteJoinForPioneerEnabled
			and not isJoinVisible(data, p2)
		then
			return
		end

		setState({
			userId = userId,
			isLeavingServer = isInOtherServerOfThisExperience(data, p, p2)
		})
	end, { p, p2 })

	local close = React.useCallback(function()
		setState(nil)
	end, {})
	local cardComponent

	if state ~= nil then
		if state.isLeavingServer then
			cardComponent = GameInviteLeaveServerConfirmation
		else
			cardComponent = getInExperienceGameJoinCard() -- inferred equivalent call
		end
	end

	local userId

	if state then
		userId = state.userId
	end

	return {
		userId = userId,
		open = open,
		close = close,
		join = joinFriendFromExperience,
		cardComponent = cardComponent
	}
end

return useGameInviteJoinCard
