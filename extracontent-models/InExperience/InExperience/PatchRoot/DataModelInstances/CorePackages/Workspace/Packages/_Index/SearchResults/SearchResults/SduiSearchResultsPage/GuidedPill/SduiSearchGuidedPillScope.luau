local parent = script:FindFirstAncestor("SearchResults").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope

local fields = { SelectedPill = "selectedPill", Suggestions = "suggestions" }

local function isOptionId(value): boolean -- 1 equivalent call inferred from this helper
	return typeof(value) == "string" and value ~= ""
end

local SduiSearchGuidedPillScope = {}
SduiSearchGuidedPillScope.Fields = fields

function SduiSearchGuidedPillScope.clear(p: string)
	local sduiClientPageScope = getSduiClientPageScope(p)
	sduiClientPageScope.set(fields.SelectedPill, nil)
	sduiClientPageScope.set(fields.Suggestions, nil)
end

function SduiSearchGuidedPillScope.getSelectedOptionForRequest(p: string)
	local v = getSduiClientPageScope(p).get(fields.SelectedPill)
	return if isOptionId(v) then v else nil -- inferred equivalent call
end

function SduiSearchGuidedPillScope.freezeSuggestions(p: string, list)
	local sduiClientPageScope = getSduiClientPageScope(p)

	if #list == 0 or sduiClientPageScope.get(fields.Suggestions) ~= nil then
		return
	end

	sduiClientPageScope.set(fields.Suggestions, list)
end

function SduiSearchGuidedPillScope.getSuggestionsForRequest(p: string)
	return getSduiClientPageScope(p).get(fields.Suggestions)
end

return SduiSearchGuidedPillScope
