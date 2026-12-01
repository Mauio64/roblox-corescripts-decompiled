local parent = script:FindFirstAncestor("SearchResults").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local Promise = require(parent.Promise)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local v = false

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

	local loadTimer = SduiLoadTimer.createLoadTimer(`{SearchAutocompleteSurface}Prewarm`)
	loadTimer.start("preload")
	return fetchSduiTemplates({
		surfaceKeys = { SearchAutocompleteSurface },
		loadTimer = loadTimer
	}, v):andThen(function()
		if not hasAutocompleteTemplates() then
			return Promise.reject("Autocomplete templates or mapping are missing")
		end

		v = false
	end):catch(function(p)
		v = true
		SduiLogger.reportError(
			SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
			{ message = tostring(p), name = SearchAutocompleteSurface },
			SearchAutocompleteSurface
		)

		return Promise.reject(p)
	end)
end

return prewarmSearchAutocompleteTemplates
