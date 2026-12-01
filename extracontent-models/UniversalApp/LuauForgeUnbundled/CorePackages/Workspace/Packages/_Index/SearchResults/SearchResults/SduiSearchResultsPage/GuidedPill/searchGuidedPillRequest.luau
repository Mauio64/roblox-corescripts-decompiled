local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/Promise")
local getSduiClientPageScope = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiCoreSystem").getSduiClientPageScope
local getSduiApiStore = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities").getSduiApiStore
local SduiSearchGuidedPillScope = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/GuidedPill/SduiSearchGuidedPillScope")

local fields = SduiSearchGuidedPillScope.Fields

local function isBusy(p2)
	return getSduiApiStore().isInFlight(p2)
end

local function nonEmptyString(p2)
	if p2 == nil or p2 == "" then
		return nil
	end

	return p2
end

local function readBoundSuggestions(suggestions)
	local boundSuggestions = {}

	if suggestions == nil then
		return boundSuggestions
	end

	for k, item in suggestions do
		local id = item.id

		if id == nil or id == "" then
			id = nil
		end

		local displayName = item.displayName

		if displayName == nil or displayName == "" then
			displayName = nil
		end

		if id ~= nil and string.match(id, "^sug_%d+$") and displayName ~= nil then
			table.insert(boundSuggestions, { id = id, query = displayName })
		end
	end

	return boundSuggestions
end

local function isKnownOption(p2, p3, items): boolean
	if p3 == "orig" then
		return true
	end

	local suggestionsForRequest = SduiSearchGuidedPillScope.getSuggestionsForRequest(p2)

	if suggestionsForRequest ~= nil then
		items = suggestionsForRequest
	end

	for k, item in items do
		if item.id == p3 then
			return true
		end
	end

	return false
end

local function rollBack(p2, p3, p4)
	local sduiClientPageScope = getSduiClientPageScope(p2)

	if sduiClientPageScope.get(fields.SelectedPill) ~= p3 then
		return
	end

	sduiClientPageScope.set(fields.SelectedPill, p4)

	if p4 == nil then
		sduiClientPageScope.set(fields.Suggestions, nil)
	end
end

return {
	tapPill = function(data)
		local configKey = data.configKey
		local selectedOption = data.selectedOption

		if getSduiApiStore().isInFlight(configKey) then
			return nil
		end

		local v5 = readBoundSuggestions(data.suggestions)
		local sduiClientPageScope = getSduiClientPageScope(configKey)
		local flag

		if selectedOption == "orig" then
			flag = true
		else
			local v6 = SduiSearchGuidedPillScope.getSuggestionsForRequest(configKey)

			if v6 == nil then
				v6 = v5
			end

			local flag2 = true

			for k, v7 in v6 do
				if v7.id == selectedOption then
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
			local v6 = sduiClientPageScope.get(fields.SelectedPill)

			if typeof(v6) == "string" and v6 == selectedOption then
				return nil
			end

			SduiSearchGuidedPillScope.freezeSuggestions(configKey, v5)
			sduiClientPageScope.set(fields.SelectedPill, selectedOption)
			return getSduiApiStore().refreshFromApi({
				configKey = configKey,
				loadTimer = data.loadTimer
			}):andThen(function(p2)
				if p2 ~= nil then
					return p2
				end

				SduiSearchGuidedPillScope.clear(configKey)
				return Promise.reject("Guided pill refresh released")
			end):catch(function(p2)
				local v8 = v6
				local sduiClientPageScope2 = getSduiClientPageScope(configKey)

				if sduiClientPageScope2.get(fields.SelectedPill) == selectedOption then
					sduiClientPageScope2.set(fields.SelectedPill, v8)

					if v8 == nil then
						sduiClientPageScope2.set(fields.Suggestions, nil)
					end
				end

				return Promise.reject(p2)
			end)
		end

		if data.onUnknownOption then
			data.onUnknownOption()
		end

		return nil
	end,
	refreshFeed = function(p2)
		local configKey = p2.configKey

		if getSduiApiStore().isInFlight(configKey) then
			return nil
		end

		return getSduiApiStore().refreshFromApi({
			configKey = p2.configKey,
			loadTimer = p2.loadTimer
		}):andThen(function(p3)
			if p3 == nil then
				SduiSearchGuidedPillScope.clear(p2.configKey)
			end

			return p3
		end):catch(function() end)
	end
}
