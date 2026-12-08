local parent = script.Parent
local parent2 = parent:FindFirstAncestor("SocialCards").Parent

local React = require(parent2.React)

require(parent.InviteTypes)
local JoinConfirmationDialog = require(parent.JoinConfirmationDialog)
local willLeaveCurrentExperience = require(parent.willLeaveCurrentExperience)

local function useJoinConfirmation(onJoin, p)
	local formatted = `{p.universeId}:{p.actorId}`

	local state, setState = React.useState(nil)
	local ref = React.useRef(false)

	local onJoin2 = React.useCallback(function()
		ref.current = false
		setState(formatted)
	end, { formatted })
	local onCancel = React.useCallback(function()
		setState(nil)
	end, {})
	local onConfirm = React.useCallback(function()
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

	local dialog

	if state == formatted then
		dialog = React.createElement(JoinConfirmationDialog, {
			isSameExperience = string.format("%d", game.GameId) == p.universeId,
			onConfirm = onConfirm,
			onCancel = onCancel
		})
	end

	return { onJoin = onJoin2, dialog = dialog }
end

return useJoinConfirmation
