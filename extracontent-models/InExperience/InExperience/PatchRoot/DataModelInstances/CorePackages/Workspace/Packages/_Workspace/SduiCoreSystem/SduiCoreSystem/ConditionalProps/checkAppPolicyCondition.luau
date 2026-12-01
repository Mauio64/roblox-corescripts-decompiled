local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local parent = SduiCoreSystem.Parent
require(parent.UniversalAppPolicy)
local resolveSduiPolicyField = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)

local function checkSingleField(p, value) -- 1 equivalent call inferred from this helper
	if type(value) ~= "string" then
		return false
	end

	local sduiPolicyField, v = resolveSduiPolicyField(p, value)

	if sduiPolicyField then
		return v and true or false
	end

	local rawPolicy = p.getRawPolicy()
	return rawPolicy ~= nil and (rawPolicy[value] and true or false)
end

local function checkAppPolicyCondition(p, list): boolean
	if p == nil or type(list) ~= "table" or #list == 0 then
		return false
	end

	for _, item in list do
		if not checkSingleField(p, item) then -- inferred equivalent call
			return false
		end
	end

	return true
end

return checkAppPolicyCondition
