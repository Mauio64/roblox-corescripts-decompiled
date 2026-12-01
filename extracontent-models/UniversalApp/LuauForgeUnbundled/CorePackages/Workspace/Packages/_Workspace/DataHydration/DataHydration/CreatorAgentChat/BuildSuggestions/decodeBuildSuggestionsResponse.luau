local fFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags").FFlagBuildFTUXChipInfiniteScroll

local function decodeBuildSuggestionsResponse(data)
	local chips = if typeof(data) == "table" then data.chips else nil
	local options = if typeof(chips) == "table" then chips.options else nil

	if typeof(options) ~= "table" then
		error("build suggestions response is missing chips.options")
	end

	local v5 = {}

	for k, option in options do
		if not (typeof(option) == "table" and typeof(option.value) == "string" and option.value ~= "") then
			continue
		end

		table.insert(v5, { value = option.value })
	end

	local prompt = if typeof(data.prompt) == "string" then data.prompt else nil
	local seed

	if fFlagBuildFTUXChipInfiniteScroll and typeof(data.seed) == "string" then
		seed = data.seed
	end

	local v6 = if fFlagBuildFTUXChipInfiniteScroll and typeof(data.cursor) == "string" then data.cursor else nil
	return { prompt = prompt, seed = seed, cursor = v6, chips = v5 }
end

return decodeBuildSuggestionsResponse
