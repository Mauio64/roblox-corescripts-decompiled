local parent = script:FindFirstAncestor("DataHydration").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagBuildFTUXChipInfiniteScroll = SharedFlags.FFlagBuildFTUXChipInfiniteScroll

local function decodeBuildSuggestionsResponse(data)
	local chips

	if typeof(data) == "table" then
		chips = data.chips
	end

	local options

	if typeof(chips) == "table" then
		options = chips.options
	end

	if typeof(options) ~= "table" then
		error("build suggestions response is missing chips.options")
	end

	local chips2 = {}

	for _, option in options do
		if not (typeof(option) == "table" and typeof(option.value) == "string" and option.value ~= "") then
			continue
		end

		table.insert(chips2, { value = option.value })
	end

	local prompt

	if typeof(data.prompt) == "string" then
		prompt = data.prompt
	end

	local seed

	if FFlagBuildFTUXChipInfiniteScroll and typeof(data.seed) == "string" then
		seed = data.seed
	end

	local cursor

	if FFlagBuildFTUXChipInfiniteScroll and typeof(data.cursor) == "string" then
		cursor = data.cursor
	end

	return { prompt = prompt, seed = seed, cursor = cursor, chips = chips2 }
end

return decodeBuildSuggestionsResponse
