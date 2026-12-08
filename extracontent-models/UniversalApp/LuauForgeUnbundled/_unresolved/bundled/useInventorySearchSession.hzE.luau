local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useRouteName = require("@game/CorePackages/Workspace/Packages/Navigation").useRouteName
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode
local avatarExperienceAnalyticsService = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").AvatarExperienceAnalyticsService
local module = require("@luauforge/bundled/fRd")
local module2 = require("@luauforge/bundled/egQ")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fullView = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Enums.FullView

local module4 = require("@luauforge/bundled/eiW")
local module5 = require("@luauforge/bundled/haV")
local module6 = require("@luauforge/bundled/ejC")
require("@luauforge/bundled/ejB")
local module7 = require("@luauforge/bundled/haw")
local module8 = require("@luauforge/bundled/eAF")
local module9 = require("@luauforge/bundled/hwK")
local module10 = require("@luauforge/bundled/hjp")
local useInventorySearchQuery = module.Hooks.useInventorySearchQuery

local useAvatarEditorStores = module.Context.useAvatarEditorStores
local categories = module.Enums.Categories
local avatarEditorCategories = module2.Enums.AvatarEditorCategories
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local fFlagAXInventorySearchRestoreSelection = AvatarExperienceFlags.FFlagAXInventorySearchRestoreSelection

local function selectEditorCategories(p2)
	return p2.AvatarExperience.AvatarEditor.Categories
end

local function getCategoryIndex(p2)
	for k, v5 in module4() do
		if v5.NavigationKey == p2 then
			return v5.Category
		end
	end

	return nil
end

local function useInventorySearchSession(data): boolean
	local v5 = useAvatarEditorStores()
	local v6 = useDispatch()
	local v7 = module8(module7)
	local v8 = module8(avatarExperienceAnalyticsService)

	local v9 = useRouteName()
	local v10 = useSelector(function(p2): boolean
		return p2.DeviceOrientation == deviceOrientationMode.Portrait
	end)

	local sortAndFiltersStore = v5.sortAndFiltersStore
	local v11 = useInventorySearchQuery()
	local ref = React.useRef(v11)

	local ref2 = React.useRef(sortAndFiltersStore.getFiltersCount(false) == 0)
	local v12

	if fFlagAXInventorySearchRestoreSelection then
		v12 = useSelector(selectEditorCategories)
	end

	local ref3 = if fFlagAXInventorySearchRestoreSelection then React.useRef(v12) else nil

	if fFlagAXInventorySearchRestoreSelection then
		ref3.current = v12
	end

	local ref4 = if fFlagAXInventorySearchRestoreSelection then React.useRef(nil) else nil

	local useEffect = React.useEffect
	local function fn()
		local current = ref.current
		ref.current = v11

		if v11 == current then
			return
		end

		if v11 == "" then
			if v10 then
				v6(module10(v8, v9, fullView.None))
			end

			if fFlagAXInventorySearchRestoreSelection then
				local current2 = ref4.current
				ref4.current = nil
				local all = avatarEditorCategories.All
				local flag = true
				local category

				for k, v13 in module4() do
					if v13.NavigationKey == all then
						category = v13.Category
						flag = false
						break
					end
				end

				if flag then
					category = nil
				end

				local v13

				if current2 == nil or current2.slotCategory == categories.All then
					v13 = true
				else
					v13 = not (category == nil) and current2.category == category
				end

				if v10 and v13 then
					data.setSlotCategory(categories.Avatars)
					data.setSlotIndex(1)
					local avatars = avatarEditorCategories.Avatars
					local flag2 = true
					local category2

					for k, v16 in module4() do
						if v16.NavigationKey == avatars then
							category2 = v16.Category
							flag2 = false
							break
						end
					end

					if flag2 then
						category2 = nil
					end

					v6(module6(category2, nil))
				elseif current2 then
					data.setSlotCategory(current2.slotCategory)
					data.setSlotIndex(current2.slotIndex)
					v6(module6(current2.category, current2.subcategory, current2.subcategoryFilter))
				end
			end

			local v13 = sortAndFiltersStore.getFiltersCount(false) > 0
			local resetSortAndFilters = sortAndFiltersStore.resetSortAndFilters

			if resetSortAndFilters and v13 then
				resetSortAndFilters()
			end

			if ref2.current and not v13 then
				return
			end

			ref2.current = true
			local thumbnailLatencyStores = v5.thumbnailLatencyStores

			for k, categoryInventoryStore in v5.categoryInventoryStores do
				categoryInventoryStore.startNewSearch()

				if not (fFlagAXEditorEnableThumbnailLatencyStore and thumbnailLatencyStores) then
					continue
				end

				local thumbnailLatencyStore = thumbnailLatencyStores[k]

				if thumbnailLatencyStore then
					thumbnailLatencyStore.startTracking()
				end
			end
		else
			if v10 then
				v6(module10(v8, v9, fullView.UIFullView))
			else
				v6(module9(v8, v9))
			end

			if current == "" then
				ref2.current = sortAndFiltersStore.getFiltersCount(false) == 0
			end

			if fFlagAXInventorySearchRestoreSelection and current == "" and data.getSlotSelection then
				local slotSelection, v13 = data.getSlotSelection()
				local current2 = ref3.current

				ref4.current = {
					slotCategory = slotSelection,
					slotIndex = v13,
					category = current2 and current2.category,
					subcategory = current2 and current2.subcategory,
					subcategoryFilter = current2 and current2.subcategoryFilter
				}
			end

			for k, v13 in module4() do
				if v13.NavigationKey == avatarEditorCategories.All then
					data.setSlotCategory(categories.All)
					data.setSlotIndex(1)
					v6(module5(v13.Category, nil, v7))
					return
				end
			end
		end
	end

	local setSlotCategory = data.setSlotCategory
	local setSlotIndex = data.setSlotIndex

	local v14 = if fFlagAXInventorySearchRestoreSelection then data.getSlotSelection else nil
	useEffect(fn, {
		v11,
		v5,
		sortAndFiltersStore,
		setSlotCategory,
		setSlotIndex,
		v6,
		v7,
		v8,
		v9,
		v10,
		v14
	})

	return v11 ~= ""
end

return useInventorySearchSession
