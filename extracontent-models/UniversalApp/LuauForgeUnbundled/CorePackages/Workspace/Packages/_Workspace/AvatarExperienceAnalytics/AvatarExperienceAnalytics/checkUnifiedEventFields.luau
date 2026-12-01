local UnifiedEventTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Generated/UnifiedEventTypes")

local function hasValidValue(p2, value): boolean
	local toEnum = p2.toEnum

	if toEnum == nil then
		local luauType = p2.luauType
		return luauType == nil or type(value) == luauType
	end

	return type(value) == "number" and toEnum(value) ~= nil
end

local function hasValidValues(p2): boolean
	for k, payloadKeyCheck in UnifiedEventTypes.PayloadKeyChecks do
		local v5 = p2[k]

		if v5 == nil then
			continue
		end

		local toEnum = payloadKeyCheck.toEnum
		local v6

		if toEnum == nil then
			local luauType = payloadKeyCheck.luauType
			v6 = luauType == nil or type(v5) == luauType
		else
			v6 = type(v5) == "number" and toEnum(v5) ~= nil
		end

		if not v6 then
			return false
		end
	end

	return true
end

local function hasAll(p2, items): boolean
	for k, item in items do
		if p2[item] == nil then
			return false
		end
	end

	return true
end

local function hasAny(p2, items): boolean
	for k, item in items do
		if p2[item] ~= nil then
			return true
		end
	end

	return false
end

local function hasAction(p2, p3): boolean
	for k, action in p2.actions do
		if action == p3 then
			return true
		end
	end

	return false
end

local function matchesShape(p2, action, payloadShape)
	local flag = true
	local v5

	for k, action2 in payloadShape.actions do
		if action2 == action then
			v5 = true
			flag = false
			break
		end
	end

	if flag then
		v5 = false
	end

	if not v5 then
		return false
	end

	local flag2 = true
	local flag3

	for k, v6 in payloadShape.required do
		if p2[v6] == nil then
			flag3 = false
			flag2 = false
			break
		end
	end

	if flag2 then
		flag3 = true
	end

	if not flag3 then
		return false
	end

	local flag4 = true
	local v6

	for k, v7 in payloadShape.forbidden do
		if p2[v7] ~= nil then
			v6 = true
			flag4 = false
			break
		end
	end

	if flag4 then
		v6 = false
	end

	if not v6 then
		local anyOf = payloadShape.anyOf
		local v7

		if anyOf == nil then
			v7 = true
		else
			for k, v8 in anyOf do
				if p2[v8] ~= nil then
					return true
				end
			end

			v7 = false
		end

		return v7
	end

	return false
end

local function checkUnifiedEventFields(p2): boolean
	if not hasValidValues(p2) then
		return false
	end

	for k, payloadShape in UnifiedEventTypes.PayloadShapes do
		if matchesShape(p2, p2.action, payloadShape) then
			return true
		end
	end

	return false
end

return checkUnifiedEventFields
