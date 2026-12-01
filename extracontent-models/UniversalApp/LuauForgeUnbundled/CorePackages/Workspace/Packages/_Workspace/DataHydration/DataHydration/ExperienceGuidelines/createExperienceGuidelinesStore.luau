require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")

local createSingleEntityResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createSingleEntityResolver")

local FFlagExperienceGuidelinesRatingDisplayStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Flags/FFlagExperienceGuidelinesRatingDisplayStore")

local createRatingDisplayResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/createRatingDisplayResolver")
local fetchExperienceGuidelines = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/fetchExperienceGuidelines")
local syncGuidelinesAgeToGameStores = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/syncGuidelinesAgeToGameStores").syncGuidelinesAgeToGameStores
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/ExperienceGuidelinesStoreTypes")

local function createExperienceGuidelinesStore(options)
	local v5 = options or {}
	local v6 = { network = v5.network, baseUrl = v5.baseUrl }

	local v7 = createSingleEntityResolver(function(p2)
		return fetchExperienceGuidelines.fetchDetailedGuidelines(p2, v6):andThen(function(p3)
			syncGuidelinesAgeToGameStores(p2, p3)
			return p3
		end)
	end)

	local v8 = if FFlagExperienceGuidelinesRatingDisplayStore then createRatingDisplayResolver(v6) else nil
	local experienceGuidelinesStore = {
		getDetailedGuidelines = v7.get,
		fetchDetailedGuidelines = v7.fetch,
		refreshDetailedGuidelines = function(p2)
			return fetchExperienceGuidelines.fetchDetailedGuidelines(p2, v6):andThen(function(p3)
				v7.cache.replaceItem(tostring(p2), p3)
				syncGuidelinesAgeToGameStores(p2, p3)
				return p3
			end)
		end,
		getAndFetchDetailedGuidelines = v7.getAndFetch,
		updateDetailedGuidelines = function(p2, p3)
			v7.update(p2, p3)
			syncGuidelinesAgeToGameStores(p2, p3)
		end,
		getRatingDisplay = 0,
		getAndFetchRatingDisplay = 0,
		getAndFetchRatingDisplays = 0,
		fetchRatingDisplay = 0,
		clear = 0,
		dispose = 0
	}

	local v9 = if FFlagExperienceGuidelinesRatingDisplayStore then v8.getRatingDisplay else nil
	experienceGuidelinesStore.getRatingDisplay = v9

	local v10 = if FFlagExperienceGuidelinesRatingDisplayStore then v8.getAndFetchRatingDisplay else nil
	experienceGuidelinesStore.getAndFetchRatingDisplay = v10

	local v11 = if FFlagExperienceGuidelinesRatingDisplayStore then v8.getAndFetchRatingDisplays else nil
	experienceGuidelinesStore.getAndFetchRatingDisplays = v11

	local v12 = if FFlagExperienceGuidelinesRatingDisplayStore then v8.fetchRatingDisplay else nil
	experienceGuidelinesStore.fetchRatingDisplay = v12

	experienceGuidelinesStore.clear = FFlagExperienceGuidelinesRatingDisplayStore and function()
		v7.clear()
		v8.clear()
	end or v7.clear
	experienceGuidelinesStore.dispose = FFlagExperienceGuidelinesRatingDisplayStore and function()
		v7.dispose()
		v8.dispose()
	end or v7.dispose
	return experienceGuidelinesStore
end

return createExperienceGuidelinesStore
