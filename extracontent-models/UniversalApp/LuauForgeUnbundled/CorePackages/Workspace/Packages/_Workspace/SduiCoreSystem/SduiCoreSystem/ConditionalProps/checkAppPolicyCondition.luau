require("@game/CorePackages/Workspace/Packages/_Workspace/SduiCoreSystem/UniversalAppPolicy")
local resolveSduiPolicyField = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiCoreSystem/SduiCoreSystem/ClientBinding/resolveSduiPolicyField")

local function checkSingleField(p2, value)
	if type(value) ~= "string" then
		return false
	end

	local v5, v6 = resolveSduiPolicyField(p2, value)

	if v5 then
		return v6 and true or false
	end

	local rawPolicy = p2.getRawPolicy()
	return rawPolicy ~= nil and (rawPolicy[value] and true or false)
end

local function checkAppPolicyCondition(p2, list): boolean
	if p2 == nil or type(list) ~= "table" or #list == 0 then
		return false
	end

	for k, item in list do
		local v5

		if type(item) == "string" then
			local v6, v7 = resolveSduiPolicyField(p2, item)

			if v6 then
				v5 = v7 and true or false
			else
				local rawPolicy = p2.getRawPolicy()
				v5 = not (rawPolicy == nil) and (rawPolicy[item] and true or false)
			end
		else
			v5 = false
		end

		if not v5 then
			return false
		end
	end

	return true
end

return checkAppPolicyCondition
