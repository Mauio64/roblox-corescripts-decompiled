local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local parent = AvatarExperienceSlotBasedEditor.Parent

local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local useAvatarEditorStores = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)

local signal = Signals.createSignal("")

local function useInventorySearchQuery()
	local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
	local v

	if inventorySearchStore then
		v = inventorySearchStore.getQuery
	else
		v = signal
	end

	return useSignalState(v)
end

return useInventorySearchQuery
