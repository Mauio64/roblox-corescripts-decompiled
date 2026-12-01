local HttpService = game:GetService("HttpService")

local dataStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/DataHydration").DataStatus
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/Http").Url
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore

local getSearchAutocompleteConfigKey = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/getSearchAutocompleteConfigKey")
local prewarmSearchAutocompleteTemplates = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/prewarmSearchAutocompleteTemplates")
local SearchAutocompleteInputDataIdentifier = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/SearchAutocompleteInputDataIdentifier")
local SearchAutocompleteSurface = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchAutocomplete/SearchAutocompleteSurface")

local function getSearchAutocompleteUrl(p2)
	return string.format(
		"%sgames-autocomplete/v2/get-suggestion/%s",
		url.APIS_URL,
		HttpService:UrlEncode(p2)
	)
end

local function fetchSearchAutocompleteIfNeeded(p2, loadTimer, callback)
	local v5 = getSearchAutocompleteConfigKey(p2)
	return prewarmSearchAutocompleteTemplates():andThen(function()
		if callback and not callback() then
			return nil
		end

		local search_autocomplete = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/ServiceContractsProto").apppageplatform.search.search_autocomplete
		local sduiApiStore = getSduiApiStore()
		local data, v6 = sduiApiStore.getData(v5)
		local v7 = data.status(false) == dataStatus.Failed

		local v8 = not (v7 or v6)
			and not sduiApiStore.isInFlight(v5)
			and sduiApiStore.getInputData(v5, SearchAutocompleteInputDataIdentifier) ~= nil
		return sduiApiStore.fetchIfNeeded({
			responseType = sduiResponseType.Protobuf,
			url = string.format(
				"%sgames-autocomplete/v2/get-suggestion/%s",
				url.APIS_URL,
				HttpService:UrlEncode(p2)
			),
			surfaceKey = SearchAutocompleteSurface,
			configKey = v5,
			loadTimer = loadTimer,
			apiProto = search_autocomplete.GetSearchAutocompleteResponse,
			parseTemplateEntriesFromResponse = function()
				return {}, {}, {}
			end,
			parseLocalizedLiteralsFromResponse = function()
				return getSduiTemplateStore().getLocalizedLiterals()
			end,
			enableTemplateCache = true,
			isResponseCurrent = function(): boolean
				return getSearchAutocompleteConfigKey(p2) == v5
			end
		}, v7):andThen(function()
			return v8
		end)
	end)
end

return fetchSearchAutocompleteIfNeeded
