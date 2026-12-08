local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local parent = AvatarExperienceSlotBasedEditor.Parent
local React = require(parent.React)

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarEditorStores = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)

local useInventorySearchQuery = require(AvatarExperienceSlotBasedEditor.Hooks.useInventorySearchQuery)

require(script.Parent.InventorySearchTopBarView)

local function useInventorySearchTopBarViewModel()
	local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
	local query = useInventorySearchQuery()
	local v = useNavigation()
	return {
		query = query,
		searchBarRef = React.useRef(nil),
		onFocus = React.useCallback(function(object)
			object:ReleaseFocus()

			if inventorySearchStore and inventorySearchStore.getQuery(false) ~= "" then
				v.navigate(AvatarScreen.InventorySearchLanding)
			end
		end, { inventorySearchStore, v }),
		onClear = React.useCallback(function()
			if inventorySearchStore then
				inventorySearchStore.clearQuery()
			end

			v.navigate(AvatarScreen.InventorySearchLanding)
		end, { inventorySearchStore, v }),
		onCancel = React.useCallback(function()
			if inventorySearchStore then
				inventorySearchStore.clearQuery()
			end
		end, { inventorySearchStore })
	}
end

return useInventorySearchTopBarViewModel
