local getSduiClientPageScope = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiCoreSystem").getSduiClientPageScope

local v5 = { SelectedPill = "selectedPill", Suggestions = "suggestions" }

local function isOptionId(value): boolean
	return typeof(value) == "string" and value ~= ""
end

return {
	Fields = v5,
	clear = function(p2)
		local sduiClientPageScope = getSduiClientPageScope(p2)
		sduiClientPageScope.set(v5.SelectedPill, nil)
		sduiClientPageScope.set(v5.Suggestions, nil)
	end,
	getSelectedOptionForRequest = function(p2)
		local v6 = getSduiClientPageScope(p2).get(v5.SelectedPill)
		local v7 = typeof(v6) == "string" and v6 ~= ""

		if v7 then
			return v6
		end

		return nil
	end,
	freezeSuggestions = function(p2, list)
		local sduiClientPageScope = getSduiClientPageScope(p2)

		if #list == 0 or sduiClientPageScope.get(v5.Suggestions) ~= nil then
			return
		end

		sduiClientPageScope.set(v5.Suggestions, list)
	end,
	getSuggestionsForRequest = function(p2)
		return getSduiClientPageScope(p2).get(v5.Suggestions)
	end
}
