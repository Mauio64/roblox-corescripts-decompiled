local function sortedKeys(result)
	local result2 = {}

	for k in result do
		if type(k) == "string" then
			table.insert(result2, k)
		end
	end

	table.sort(result2)
	return result2
end

local function buildVariableEvaluations(p2, value)
	if type(value) == "boolean" then
		return {
			{ flag = p2, result = value }
		}
	end

	if type(value) ~= "string" and type(value) ~= "number" then
		return nil
	end

	local v5 = tostring(value)
	return {
		{ flag = p2, result = v5 },
		{
			flag = p2 .. ":" .. v5,
			result = true
		}
	}
end

local function buildIxpFeatureFlagsContext(object)
	local success, result = pcall(function()
		return object:GetRegisteredUserLayersToStatus()
	end)

	if not success or type(result) ~= "table" then
		return nil
	end

	local v5 = {}

	for k, v6 in sortedKeys(result) do
		if result[v6] ~= Enum.IXPLoadingStatus.Initialized then
			continue
		end

		local success2, result2 = pcall(function()
			return object:GetUserLayerVariables(v6)
		end)

		if not (success2 and type(result2) == "table") then
			continue
		end

		for k2, v7 in sortedKeys(result2) do
			local variableEvaluations = buildVariableEvaluations(
				string.format("ixp.%s.%s", v6, v7),
				result2[v7]
			)

			if variableEvaluations == nil or #v5 + #variableEvaluations > 100 then
				continue
			end

			table.move(variableEvaluations, 1, #variableEvaluations, #v5 + 1, v5)
		end
	end

	if #v5 == 0 then
		return nil
	end

	return { values = v5 }
end

return buildIxpFeatureFlagsContext
