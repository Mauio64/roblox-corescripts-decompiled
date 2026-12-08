local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/AvatarExperienceFlags")

local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/Signals")

local InventoryFilters = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Enums/InventoryFilters")
local InventorySorts = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Enums/InventorySorts")

local fFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local function getDefaultSortAndFilters()
	if fFlagAXInventoryDurablesExpiredFilter then
		return { filter = InventoryFilters.Active, sort = InventorySorts.Newest }
	end

	return { sort = InventorySorts.Newest }
end

local function createSortAndFiltersStore()
	local signal, v5 = Signals.createSignal(getDefaultSortAndFilters())

	local function resetSortAndFilters()
		v5(getDefaultSortAndFilters())
	end

	local sortAndFiltersStore = {
		getSortAndFilters = signal,
		getFiltersCount = Signals.createComputed(function(p2)
			if fFlagAXInventoryDurablesExpiredFilter then
				local v6 = signal(p2)
				local count = 0

				if v6.sort ~= InventorySorts.Newest then
					count += 1
				end

				if v6.filter ~= InventoryFilters.Active then
					count += 1
				end

				return count
			elseif signal(p2).sort == InventorySorts.Newest then
				return 0
			else
				return 1
			end
		end),
		applySortAndFilters = function(p2)
			v5(p2)
		end,
		resetSortAndFilters = 0
	}

	if not fFlagAXEnableInventorySearch then
		resetSortAndFilters = nil
	end

	sortAndFiltersStore.resetSortAndFilters = resetSortAndFilters
	return sortAndFiltersStore
end

return createSortAndFiltersStore
