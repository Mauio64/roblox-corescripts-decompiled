local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)

local function useContinueAction()
	local onClose = React.useContext(WorkshopWindowContext).onClose
	local v = useSignalState(getAvatarStateStore)
	local v2 = useSignalState(getUiStateStore)

	return React.useCallback(function()
		if v.getHasChanges(false) or v.getHasPendingAvatar(false) then
			v2.setIsRespawnDialogOpen(true)
		else
			onClose()
		end
	end, { v, v2, onClose })
end

return useContinueAction
