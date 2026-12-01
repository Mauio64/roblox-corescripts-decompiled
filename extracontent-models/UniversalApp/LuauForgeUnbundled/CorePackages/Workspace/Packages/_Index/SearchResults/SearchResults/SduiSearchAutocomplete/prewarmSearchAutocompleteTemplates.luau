local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiCoreSystem")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/Promise")
local SearchAutocompleteSurface = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/SearchAutocompleteSurface")

local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local sduiLogger = SduiCoreSystem.SduiLogger
local sduiErrors = SduiCoreSystem.SduiErrors
local v5 = false

local function hasAutocompleteTemplates(): boolean
	local sduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore()
	local cachedRobloxComponentToTemplateId = sduiTemplateStore.getCachedRobloxComponentToTemplateId(SearchAutocompleteSurface)
	local searchAutocompleteList = cachedRobloxComponentToTemplateId.SearchAutocompleteList
	local searchAutocompleteSuggestion = cachedRobloxComponentToTemplateId.SearchAutocompleteSuggestion
	return searchAutocompleteList ~= nil
		and searchAutocompleteSuggestion ~= nil
		and sduiTemplateStore.getTemplate(searchAutocompleteList) ~= nil
		and sduiTemplateStore.getTemplate(searchAutocompleteSuggestion) ~= nil
end

local function prewarmSearchAutocompleteTemplates()
	local fetchSduiTemplates = SduiSharedUtilities.fetchSduiTemplates

	if fetchSduiTemplates == nil then
		return Promise.reject("Autocomplete requires client-driven templates")
	end

	local loadTimer = sduiLoadTimer.createLoadTimer(`{module4}Prewarm`)
	loadTimer.start("preload")
	return fetchSduiTemplates({
		surfaceKeys = { SearchAutocompleteSurface },
		loadTimer = loadTimer
	}, v5):andThen(function()
		if not hasAutocompleteTemplates() then
			return Promise.reject("Autocomplete templates or mapping are missing")
		end

		v5 = false
	end):catch(function(p2)
		v5 = true
		sduiLogger.reportError(
			sduiErrors.SduiErrorType.FailedToPrewarmTemplates,
			{ message = tostring(p2), name = SearchAutocompleteSurface },
			SearchAutocompleteSurface
		)

		return Promise.reject(p2)
	end)
end

return prewarmSearchAutocompleteTemplates
