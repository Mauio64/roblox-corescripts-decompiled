local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local Signals = require(parent.Signals)
local createSignal = Signals.createSignal

local function createUiStateStore()
	local signal, setLastMeasuredGridWidth = createSignal(0)

	local signal2, setIsRespawnDialogOpen = createSignal(false)

	return {
		getLastMeasuredGridWidth = signal,
		setLastMeasuredGridWidth = setLastMeasuredGridWidth,
		getIsRespawnDialogOpen = signal2,
		setIsRespawnDialogOpen = setIsRespawnDialogOpen
	}
end

return createUiStateStore
