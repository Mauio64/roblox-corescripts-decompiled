local parent = script:FindFirstAncestor("SearchResults").Parent

local DiscoveryUtils = require(parent.DiscoveryUtils)
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger

local function toLegacyAutocompleteSuggestion(data)
	if data == nil then
		return nil
	end

	if typeof(data.prefix) ~= "string" or data.suggestions == nil then
		DiscoveryEventErrorLogger.reportError(
			"SearchAutocomplete",
			"toLegacyAutocompleteSuggestion: ranked data has no prefix or suggestions"
		)

		return nil
	end

	local entries = {}

	for _, suggestion in data.suggestions do
		local v = suggestion.search_query

		if typeof(v) ~= "string" or v == "" then
			DiscoveryEventErrorLogger.reportError(
				"SearchAutocomplete",
				"toLegacyAutocompleteSuggestion: row has no search_query"
			)
			return nil
		end

		local suggestion_type = suggestion.suggestion_type

		if suggestion_type == "SUGGESTION_TYPE_RICH" then
			local v2 = {
				type = 0,
				searchQuery = v,
				canonicalTitle = 0,
				universeId = 0,
				position = 0
			}

			if suggestion.canonical_title and suggestion.canonical_title ~= "" then
				v = suggestion.canonical_title
			end

			v2.canonicalTitle = v

			v2.universeId = suggestion.universe_id
			v2.position = suggestion.position
			table.insert(entries, v2)
		elseif suggestion_type == "SUGGESTION_TYPE_QUERY" or suggestion_type == "SUGGESTION_TYPE_TRENDING_QUERY" then
			table.insert(entries, { type = 1, searchQuery = v, position = suggestion.position })
		else
			DiscoveryEventErrorLogger.reportError(
				"SearchAutocomplete",
				"toLegacyAutocompleteSuggestion: unsupported suggestion_type",
				{ suggestionType = tostring(suggestion_type) }
			)

			return nil
		end
	end

	return {
		prefix = data.prefix,
		algorithmName = data.algorithm_name or "",
		entries = entries
	}
end

return toLegacyAutocompleteSuggestion
