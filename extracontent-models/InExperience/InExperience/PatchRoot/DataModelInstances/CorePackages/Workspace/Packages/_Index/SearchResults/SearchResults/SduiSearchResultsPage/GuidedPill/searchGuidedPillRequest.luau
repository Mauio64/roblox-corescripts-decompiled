local parent = script:FindFirstAncestor("SearchResults").Parent

local Promise = require(parent.Promise)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiSearchGuidedPillScope = require(script.Parent.SduiSearchGuidedPillScope)

local Fields = SduiSearchGuidedPillScope.Fields

local function isBusy(configKey: string) -- 2 equivalent calls inferred from this helper
	return getSduiApiStore().isInFlight(configKey)
end

local function nonEmptyString(p: string?) -- 2 equivalent calls inferred from this helper
	return if not (p == nil or p == "") then p else nil
end

local function readBoundSuggestions(suggestions)
	local boundSuggestions = {}

	if suggestions == nil then
		return boundSuggestions
	end

	for _, item in suggestions do
		local id = nonEmptyString(item.id) -- inferred equivalent call
		local query = nonEmptyString(item.displayName) -- inferred equivalent call

		if id ~= nil and string.match(id, "^sug_%d+$") and query ~= nil then
			table.insert(boundSuggestions, { id = id, query = query })
		end
	end

	return boundSuggestions
end

local function isKnownOption(p: string, p2: string, items): boolean
	if p2 == "orig" then
		return true
	end

	local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(p)

	if suggestionsForRequest ~= nil then
		items = suggestionsForRequest
	end

	for _, item in items do
		if item.id == p2 then
			return true
		end
	end

	return false
end

local function rollBack(configKey: string, selectedOption: string, p) -- 1 equivalent call inferred from this helper
	local sduiClientPageScope = getSduiClientPageScope(configKey)

	if sduiClientPageScope.get(Fields.SelectedPill) ~= selectedOption then
		return
	end

	sduiClientPageScope.set(Fields.SelectedPill, p)

	if p == nil then
		sduiClientPageScope.set(Fields.Suggestions, nil)
	end
end

local SearchGuidedPillRequest = {}

function SearchGuidedPillRequest.tapPill(data)
	local configKey = data.configKey
	local selectedOption = data.selectedOption

	if isBusy(configKey) then -- inferred equivalent call
		return nil
	end

	local v = readBoundSuggestions(data.suggestions)
	local sduiClientPageScope = getSduiClientPageScope(configKey)
	local flag

	if selectedOption == "orig" then
		flag = true
	else
		local v2 = SduiSearchGuidedPillScope.getSuggestionsForRequest(configKey)

		if v2 == nil then
			v2 = v
		end

		local flag2 = true

		for _, v3 in v2 do
			if v3.id == selectedOption then
				flag = true
				flag2 = false
				break
			end
		end

		if flag2 then
			flag = false
		end
	end

	if flag then
		local v2 = sduiClientPageScope.get(Fields.SelectedPill)

		if typeof(v2) == "string" and v2 == selectedOption then
			return nil
		end

		SduiSearchGuidedPillScope.freezeSuggestions(configKey, v)
		sduiClientPageScope.set(Fields.SelectedPill, selectedOption)
		return getSduiApiStore().refreshFromApi({
			configKey = configKey,
			loadTimer = data.loadTimer
		}):andThen(function(p)
			if p ~= nil then
				return p
			end

			SduiSearchGuidedPillScope.clear(configKey)
			return Promise.reject("Guided pill refresh released")
		end):catch(function(p)
			rollBack(configKey, selectedOption, v2) -- inferred equivalent call
			return Promise.reject(p)
		end)
	end

	if data.onUnknownOption then
		data.onUnknownOption()
	end

	return nil
end

function SearchGuidedPillRequest.refreshFeed(p)
	if isBusy(p.configKey) then -- inferred equivalent call
		return nil
	end

	return getSduiApiStore().refreshFromApi({ configKey = p.configKey, loadTimer = p.loadTimer }):andThen(function(p2)
		if p2 == nil then
			SduiSearchGuidedPillScope.clear(p.configKey)
		end

		return p2
	end):catch(function() end)
end

return SearchGuidedPillRequest
