local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/Signals")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/SignalsReact").useSignalState

local useAvatarEditorStores = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Context/useAvatarEditorStores")

local signal = Signals.createSignal("")

local function useInventorySearchQuery()
	local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
	local v6 = if inventorySearchStore then inventorySearchStore.getQuery else signal
	return useSignalState(v6)
end

return useInventorySearchQuery
