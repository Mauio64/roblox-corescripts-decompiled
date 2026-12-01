local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

require(parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)

local FFlagExperienceGuidelinesRatingDisplayStore = require(DataHydration.Flags.FFlagExperienceGuidelinesRatingDisplayStore)

local createRatingDisplayResolver = require(script.Parent.createRatingDisplayResolver)
local fetchExperienceGuidelines = require(script.Parent.fetchExperienceGuidelines)
local syncGuidelinesAgeToGameStores = require(script.Parent.syncGuidelinesAgeToGameStores)
local syncGuidelinesAgeToGameStores2 = syncGuidelinesAgeToGameStores.syncGuidelinesAgeToGameStores
require(script.Parent.ExperienceGuidelinesStoreTypes)

local function createExperienceGuidelinesStore(options)
	local v = options or {}
	local v2 = { network = v.network, baseUrl = v.baseUrl }

	local singleEntityResolver = createSingleEntityResolver(function(p: number)
		return fetchExperienceGuidelines.fetchDetailedGuidelines(p, v2):andThen(function(p2)
			syncGuidelinesAgeToGameStores2(p, p2)
			return p2
		end)
	end)
	local v3

	if FFlagExperienceGuidelinesRatingDisplayStore then
		v3 = createRatingDisplayResolver(v2)
	else
		v3 = nil
	end

	local experienceGuidelinesStore = {
		getDetailedGuidelines = singleEntityResolver.get,
		fetchDetailedGuidelines = singleEntityResolver.fetch,
		refreshDetailedGuidelines = function(p: number)
			return fetchExperienceGuidelines.fetchDetailedGuidelines(p, v2):andThen(function(p2)
				singleEntityResolver.cache.replaceItem(tostring(p), p2)
				syncGuidelinesAgeToGameStores2(p, p2)
				return p2
			end)
		end,
		getAndFetchDetailedGuidelines = singleEntityResolver.getAndFetch,
		updateDetailedGuidelines = function(p: number, p2)
			singleEntityResolver.update(p, p2)
			syncGuidelinesAgeToGameStores2(p, p2)
		end,
		getRatingDisplay = 0,
		getAndFetchRatingDisplay = 0,
		getAndFetchRatingDisplays = 0,
		fetchRatingDisplay = 0,
		clear = 0,
		dispose = 0
	}
	local getRatingDisplay

	if FFlagExperienceGuidelinesRatingDisplayStore then
		getRatingDisplay = v3.getRatingDisplay
	end

	experienceGuidelinesStore.getRatingDisplay = getRatingDisplay
	local getAndFetchRatingDisplay

	if FFlagExperienceGuidelinesRatingDisplayStore then
		getAndFetchRatingDisplay = v3.getAndFetchRatingDisplay
	end

	experienceGuidelinesStore.getAndFetchRatingDisplay = getAndFetchRatingDisplay
	local getAndFetchRatingDisplays

	if FFlagExperienceGuidelinesRatingDisplayStore then
		getAndFetchRatingDisplays = v3.getAndFetchRatingDisplays
	end

	experienceGuidelinesStore.getAndFetchRatingDisplays = getAndFetchRatingDisplays
	local fetchRatingDisplay

	if FFlagExperienceGuidelinesRatingDisplayStore then
		fetchRatingDisplay = v3.fetchRatingDisplay
	end

	experienceGuidelinesStore.fetchRatingDisplay = fetchRatingDisplay

	experienceGuidelinesStore.clear = FFlagExperienceGuidelinesRatingDisplayStore and function()
		singleEntityResolver.clear()
		v3.clear()
	end or singleEntityResolver.clear
	experienceGuidelinesStore.dispose = FFlagExperienceGuidelinesRatingDisplayStore and function()
		singleEntityResolver.dispose()
		v3.dispose()
	end or singleEntityResolver.dispose
	return experienceGuidelinesStore
end

return createExperienceGuidelinesStore
