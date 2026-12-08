local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local RespawnDialog = require(script.Parent.RespawnDialog)

local function RespawnDialogContainer()
	local v = React.useContext(WorkshopWindowContext)
	local v2 = useSignalState(getAvatarStateStore)
	local v3 = useSignalState(getUiStateStore)
	local state, setState = React.useState(nil)

	local ref = React.useRef(true)
	React.useEffect(function()
		ref.current = true
		return function()
			ref.current = false
		end
	end, {})

	local onClose = v.onClose
	local respawn = v.respawn
	local setIsRespawnDialogOpen = v3.setIsRespawnDialogOpen

	local v4 = React.useCallback(function()
		setIsRespawnDialogOpen(false)
	end, { setIsRespawnDialogOpen })

	local ref2 = React.useRef(false)

	local v5 = React.useCallback(function(p)
		if ref2.current then
			return
		end

		ref2.current = true
		setState(p)

		task.spawn(function()
			local v5 = v2.save()
			ref2.current = false

			if ref.current then
				setState(nil)

				if v5 then
					v4()
					onClose()
				end
			end

			if v5 and p == "Respawn" then
				respawn()
			end
		end)
	end, { v2, v4, onClose, respawn })

	local onRespawn = React.useCallback(function()
		v5("Respawn")
	end, { v5 })

	local onDefer = React.useCallback(function()
		v5("Defer")
	end, { v5 })

	local onClose2 = React.useCallback(function()
		if not ref2.current then
			v4()
		end
	end, { v4 })

	return React.createElement(RespawnDialog, {
		respawnEnabled = v.respawnEnabled,
		savingChoice = state,
		onRespawn = onRespawn,
		onDefer = onDefer,
		onClose = onClose2
	})
end

return RespawnDialogContainer
