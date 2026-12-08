local BuildExperience = script:FindFirstAncestor("BuildExperience")

require(BuildExperience.Chat.chatTypes)

local function createEmptyStats()
	return { count = 0, titleSources = {}, fallbackTools = {} }
end

local function addFallbackTool(fallbackTools, p: string) -- 2 equivalent calls inferred from this helper
	if p ~= "" and not table.find(fallbackTools, p) then
		table.insert(fallbackTools, p)
	end
end

local SummarizeSteps = {}

function SummarizeSteps.summarizeSteps(list)
	local emptyStats = createEmptyStats()
	emptyStats.count = #list

	for _, item in list do
		local titleSource = item.titleSource
		emptyStats.titleSources[titleSource] = (emptyStats.titleSources[titleSource] or 0) + 1

		if item.titleSource == "fallback" and item.toolKey ~= nil then
			addFallbackTool(emptyStats.fallbackTools, item.toolKey) -- inferred equivalent call
		end
	end

	return emptyStats
end

function SummarizeSteps.combineStats(items)
	local emptyStats = createEmptyStats()

	for _, item in items do
		emptyStats.count += item.count

		for k, titleSource in item.titleSources do
			emptyStats.titleSources[k] = (emptyStats.titleSources[k] or 0) + titleSource
		end

		for _, fallbackTool in item.fallbackTools do
			addFallbackTool(emptyStats.fallbackTools, fallbackTool) -- inferred equivalent call
		end
	end

	return emptyStats
end

function SummarizeSteps.joinFallbackTools(p)
	local clone = table.clone(p)
	table.sort(clone)
	local v = ""

	for _, v2 in clone do
		if v ~= "" then
			v2 = `{v},{v2}`
		end

		if #v2 > 200 then
			break
		end

		v = v2
	end

	return v
end

return SummarizeSteps
