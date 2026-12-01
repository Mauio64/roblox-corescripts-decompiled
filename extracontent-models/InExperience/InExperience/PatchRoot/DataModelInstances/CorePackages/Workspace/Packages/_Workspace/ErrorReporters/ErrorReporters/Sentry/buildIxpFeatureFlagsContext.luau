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

local function buildVariableEvaluations(flag: string, value)
	if type(value) == "boolean" then
		return {
			{ flag = flag, result = value }
		}
	end

	if type(value) ~= "string" and type(value) ~= "number" then
		return nil
	end

	local v = tostring(value)
	return {
		{ flag = flag, result = v },
		{
			flag = flag .. ":" .. v,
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

	local values = {}

	for _, v in sortedKeys(result) do
		if result[v] ~= Enum.IXPLoadingStatus.Initialized then
			continue
		end

		local success2, result2 = pcall(function()
			return object:GetUserLayerVariables(v)
		end)

		if not (success2 and type(result2) == "table") then
			continue
		end

		for _, v2 in sortedKeys(result2) do
			local variableEvaluations = buildVariableEvaluations(string.format("ixp.%s.%s", v, v2), result2[v2])

			if variableEvaluations == nil or #values + #variableEvaluations > 100 then
				continue
			end

			table.move(variableEvaluations, 1, #variableEvaluations, #values + 1, values)
		end
	end

	if #values == 0 then
		return nil
	end

	return { values = values }
end

return buildIxpFeatureFlagsContext
