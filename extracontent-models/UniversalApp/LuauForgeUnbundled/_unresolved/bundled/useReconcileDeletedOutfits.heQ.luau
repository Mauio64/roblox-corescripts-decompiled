local module = require("@luauforge/bundled/heI")

local useFoldersStore = require("@luauforge/bundled/heH").useFoldersStore

local function useReconcileDeletedOutfits()
	local v5 = useFoldersStore()

	return {
		reconcile = module.useCallback(function(items)
			for k, item in items do
				v5.removeOutfitFromAllFolders(item)
			end
		end, { v5 })
	}
end

return useReconcileDeletedOutfits
