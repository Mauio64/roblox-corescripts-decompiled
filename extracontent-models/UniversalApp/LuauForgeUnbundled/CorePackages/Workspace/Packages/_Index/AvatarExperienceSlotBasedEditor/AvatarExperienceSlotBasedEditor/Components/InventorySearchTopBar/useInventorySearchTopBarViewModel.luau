local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/React")

local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/Navigation").useNavigation
local avatarScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/AvatarExperienceNavigation").Enums.AvatarScreen
local useAvatarEditorStores = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Context/useAvatarEditorStores")

local useInventorySearchQuery = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Hooks/useInventorySearchQuery")

require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Components/InventorySearchTopBar/InventorySearchTopBarView")

local function useInventorySearchTopBarViewModel()
	local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
	local v5 = useInventorySearchQuery()
	local v6 = useNavigation()
	return {
		query = v5,
		searchBarRef = React.useRef(nil),
		onFocus = React.useCallback(function(object)
			object:ReleaseFocus()

			if inventorySearchStore and inventorySearchStore.getQuery(false) ~= "" then
				v6.navigate(avatarScreen.InventorySearchLanding)
			end
		end, { inventorySearchStore, v6 }),
		onClear = React.useCallback(function()
			if inventorySearchStore then
				inventorySearchStore.clearQuery()
			end

			v6.navigate(avatarScreen.InventorySearchLanding)
		end, { inventorySearchStore, v6 }),
		onCancel = React.useCallback(function()
			if inventorySearchStore then
				inventorySearchStore.clearQuery()
			end
		end, { inventorySearchStore })
	}
end

return useInventorySearchTopBarViewModel
