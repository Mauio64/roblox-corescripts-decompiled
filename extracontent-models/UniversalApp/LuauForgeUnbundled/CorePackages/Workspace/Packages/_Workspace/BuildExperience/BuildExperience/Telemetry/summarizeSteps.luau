require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local function createEmptyStats()
	return { count = 0, titleSources = {}, fallbackTools = {} }
end

local function addFallbackTool(list, p2)
	if p2 ~= "" and not table.find(list, p2) then
		table.insert(list, p2)
	end
end

return {
	summarizeSteps = function(list)
		local emptyStats = createEmptyStats()
		emptyStats.count = #list

		for k, item in list do
			local titleSource = item.titleSource
			emptyStats.titleSources[titleSource] = (emptyStats.titleSources[titleSource] or 0) + 1

			if not (item.titleSource == "fallback" and item.toolKey ~= nil) then
				continue
			end

			local fallbackTools = emptyStats.fallbackTools
			local toolKey = item.toolKey

			if toolKey == "" or table.find(fallbackTools, toolKey) then
				continue
			end

			table.insert(fallbackTools, toolKey)
		end

		return emptyStats
	end,
	combineStats = function(items)
		local emptyStats = createEmptyStats()

		for k, item in items do
			emptyStats.count += item.count

			for k2, titleSource in item.titleSources do
				emptyStats.titleSources[k2] = (emptyStats.titleSources[k2] or 0) + titleSource
			end

			for k2, fallbackTool in item.fallbackTools do
				local fallbackTools = emptyStats.fallbackTools

				if fallbackTool == "" or table.find(fallbackTools, fallbackTool) then
					continue
				end

				table.insert(fallbackTools, fallbackTool)
			end
		end

		return emptyStats
	end,
	joinFallbackTools = function(p2)
		local clone = table.clone(p2)
		table.sort(clone)
		local v5 = ""

		for k, v6 in clone do
			if v5 ~= "" then
				v6 = `{v5},{v6}`
			end

			if #v6 > 200 then
				break
			end

			v5 = v6
		end

		return v5
	end
}
