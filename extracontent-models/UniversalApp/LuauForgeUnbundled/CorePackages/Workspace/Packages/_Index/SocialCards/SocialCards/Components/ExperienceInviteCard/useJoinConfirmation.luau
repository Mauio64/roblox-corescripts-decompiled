local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")

require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local JoinConfirmationDialog = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/JoinConfirmationDialog")
local willLeaveCurrentExperience = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/willLeaveCurrentExperience")

local function useJoinConfirmation(onJoin, p2)
	local formatted = `{p2.universeId}:{p2.actorId}`

	local state, setState = React.useState(nil)
	local ref = React.useRef(false)

	local v5 = React.useCallback(function()
		ref.current = false
		setState(formatted)
	end, { formatted })
	local v6 = React.useCallback(function()
		setState(nil)
	end, {})
	local v7 = React.useCallback(function()
		if ref.current or onJoin == nil then
			return
		end

		ref.current = true
		setState(nil)
		onJoin()
	end, { onJoin })

	React.useEffect(function()
		if onJoin == nil then
			setState(nil)
		end
	end, { onJoin })
	React.useEffect(function()
		setState(nil)
	end, { formatted })

	if onJoin == nil or not willLeaveCurrentExperience() then
		return { onJoin = onJoin, dialog = nil }
	end

	local v9 = if state == formatted then React.createElement(JoinConfirmationDialog, {
		isSameExperience = string.format("%d", game.GameId) == p2.universeId,
		onConfirm = v7,
		onCancel = v6
	}) else nil
	return { onJoin = v5, dialog = v9 }
end

return useJoinConfirmation
