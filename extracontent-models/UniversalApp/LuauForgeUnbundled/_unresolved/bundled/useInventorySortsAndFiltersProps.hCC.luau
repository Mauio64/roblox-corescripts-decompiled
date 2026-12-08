local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/fRd")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local inventorySorts = module.Enums.InventorySorts
local inventoryFilters = module.Enums.InventoryFilters
local useAvatarEditorStores = module.Context.useAvatarEditorStores
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module3 = require("@luauforge/bundled/hwL")

require("@luauforge/bundled/hCB")
local fFlagAXAvatarEditorStoresContext = AvatarExperienceFlags.FFlagAXAvatarEditorStoresContext
local fFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local useInventorySearchQuery = module.Hooks.useInventorySearchQuery

local function useInventorySortsAndFiltersProps(p2)
	local thumbnailLatencyStores = nil
	local sortAndFiltersStore, categoryInventoryStores

	if fFlagAXAvatarEditorStoresContext then
		local v5 = useAvatarEditorStores()
		sortAndFiltersStore = v5.sortAndFiltersStore
		categoryInventoryStores = v5.categoryInventoryStores

		if fFlagAXEditorEnableThumbnailLatencyStore then
			thumbnailLatencyStores = v5.thumbnailLatencyStores
		end
	else
		local slotBasedEditorContext = p2.slotBasedEditorContext
		sortAndFiltersStore = slotBasedEditorContext.sortAndFiltersStore
		categoryInventoryStores = slotBasedEditorContext.categoryInventoryStores

		if fFlagAXEditorEnableThumbnailLatencyStore then
			thumbnailLatencyStores = slotBasedEditorContext.thumbnailLatencyStores
		end
	end

	local searchInventoryStores, v5

	if fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext then
		searchInventoryStores = useAvatarEditorStores().searchInventoryStores
		v5 = not (useInventorySearchQuery() == "")
	else
		v5 = false
		searchInventoryStores = nil
	end

	local v6 = useSignalState(sortAndFiltersStore.getSortAndFilters)
	local v7 = module3()

	local state, setState = React.useState(v6.sort)
	local state2, setState2

	if fFlagAXInventoryDurablesExpiredFilter then
		state2, setState2 = React.useState(v6.filter)
	else
		state2 = nil
		setState2 = nil
	end

	local v8

	if fFlagAXInventoryDurablesExpiredFilter then
		v8 = v6.sort ~= state or v6.filter ~= state2
	else
		v8 = v6.sort ~= state
	end

	local v9

	if fFlagAXInventoryDurablesExpiredFilter then
		v9 = state ~= inventorySorts.Newest or state2 ~= inventoryFilters.Active
	else
		v9 = state ~= inventorySorts.Newest
	end

	local useCallback = React.useCallback
	local function fn()
		local v10 = categoryInventoryStores

		if fFlagAXEnableInventorySearch and v5 and searchInventoryStores then
			v10 = searchInventoryStores
		end

		for k, v11 in v10 do
			v11.startNewSearch()

			if not (fFlagAXEditorEnableThumbnailLatencyStore and thumbnailLatencyStores) then
				continue
			end

			local thumbnailLatencyStore = thumbnailLatencyStores[k]

			if thumbnailLatencyStore then
				thumbnailLatencyStore.startTracking()
			end
		end

		sortAndFiltersStore.applySortAndFilters({
			sort = state,
			filter = if fFlagAXInventoryDurablesExpiredFilter then state2 else nil
		})

		v7:fire()
	end

	local applySortAndFilters = sortAndFiltersStore.applySortAndFilters
	local v12 = if fFlagAXInventoryDurablesExpiredFilter then state2 else nil
	local v13 = if fFlagAXEditorEnableThumbnailLatencyStore then thumbnailLatencyStores else nil
	local v14 = if fFlagAXEnableInventorySearch then v5 else nil
	return {
		canApply = v8,
		canReset = v9,
		onApply = useCallback(fn, {
			categoryInventoryStores,
			applySortAndFilters,
			state,
			v12,
			v7,
			v13,
			v14,
			if fFlagAXEnableInventorySearch then searchInventoryStores else nil
		}),
		onReset = React.useCallback(function()
			setState(inventorySorts.Newest)

			if fFlagAXInventoryDurablesExpiredFilter then
				setState2(inventoryFilters.Active)
			end
		end, {}),
		currentSort = state,
		setCurrentSort = setState,
		currentFilter = if fFlagAXInventoryDurablesExpiredFilter then state2 else nil,
		setCurrentFilter = if fFlagAXInventoryDurablesExpiredFilter then setState2 else nil,
		closePeekViewSignal = v7
	}
end

return useInventorySortsAndFiltersProps
