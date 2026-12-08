local CorePackages = game:GetService("CorePackages")

local module = require("@luauforge/bundled/ekt")
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local defineFastFlag = game:DefineFastFlag("AXFixTallTilesForSubcategories", false)

function LUAUWEAVE_MODULE_GLOBALS_hyw_useTallTileV3(p2): boolean
	local catalogSelectionStore = module.getCatalogSelectionStore()
	local catalogSearchSelectionStore = module.getCatalogSearchSelectionStore()

	if defineFastFlag then
		local v5 = useSignalState(catalogSelectionStore.selectedCategoryInfo)
		local v6 = useSignalState(catalogSearchSelectionStore.selectedCategoryInfo)

		if p2 then
			v5 = v6
		end

		return v5.TileType == "Tall"
	else
		local v5 = useSignalState(catalogSelectionStore.selectedCategory)
		local v6 = useSignalState(catalogSearchSelectionStore.selectedCategory)

		if p2 then
			v5 = v6
		end

		return v5.TileType == "Tall"
	end
end

return LUAUWEAVE_MODULE_GLOBALS_hyw_useTallTileV3
