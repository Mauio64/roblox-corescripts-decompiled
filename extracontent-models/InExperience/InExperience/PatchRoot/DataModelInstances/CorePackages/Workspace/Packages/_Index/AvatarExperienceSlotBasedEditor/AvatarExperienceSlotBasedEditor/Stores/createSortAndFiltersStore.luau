local parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)

local Signals = require(parent.Signals)

local InventoryFilters = require(script.Parent.Parent.Enums.InventoryFilters)
local InventorySorts = require(script.Parent.Parent.Enums.InventorySorts)

local FFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local function getDefaultSortAndFilters()
	if FFlagAXInventoryDurablesExpiredFilter then
		return { filter = InventoryFilters.Active, sort = InventorySorts.Newest }
	end

	return { sort = InventorySorts.Newest }
end

local function createSortAndFiltersStore()
	local signal, v = Signals.createSignal(getDefaultSortAndFilters())

	local function resetSortAndFilters()
		v(getDefaultSortAndFilters())
	end

	local sortAndFiltersStore = {
		getSortAndFilters = signal,
		getFiltersCount = Signals.createComputed(function(p)
			if FFlagAXInventoryDurablesExpiredFilter then
				local v2 = signal(p)
				local count = 0

				if v2.sort ~= InventorySorts.Newest then
					count += 1
				end

				if v2.filter ~= InventoryFilters.Active then
					count += 1
				end

				return count
			elseif signal(p).sort == InventorySorts.Newest then
				return 0
			else
				return 1
			end
		end),
		applySortAndFilters = function(p)
			v(p)
		end,
		resetSortAndFilters = 0
	}

	if not FFlagAXEnableInventorySearch then
		resetSortAndFilters = nil
	end

	sortAndFiltersStore.resetSortAndFilters = resetSortAndFilters
	return sortAndFiltersStore
end

return createSortAndFiltersStore
