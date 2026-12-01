local UnifiedEventTypes = require(script.Parent.Generated.UnifiedEventTypes)

local function hasValidValue(payloadKeyCheck, value): boolean -- 1 equivalent call inferred from this helper
	local toEnum = payloadKeyCheck.toEnum

	if toEnum == nil then
		local luauType = payloadKeyCheck.luauType
		return luauType == nil or type(value) == luauType
	end

	return type(value) == "number" and toEnum(value) ~= nil
end

local function hasValidValues(p): boolean
	for k, payloadKeyCheck in UnifiedEventTypes.PayloadKeyChecks do
		local v = p[k]

		if v ~= nil and not hasValidValue(payloadKeyCheck, v) then -- inferred equivalent call
			return false
		end
	end

	return true
end

local function hasAll(p, required): boolean -- 1 equivalent call inferred from this helper
	for _, item in required do
		if p[item] == nil then
			return false
		end
	end

	return true
end

local function hasAny(p, forbidden): boolean -- 1 equivalent call inferred from this helper
	for _, item in forbidden do
		if p[item] ~= nil then
			return true
		end
	end

	return false
end

local function hasAction(data, p): boolean -- 1 equivalent call inferred from this helper
	for _, action in data.actions do
		if action == p then
			return true
		end
	end

	return false
end

local function matchesShape(p, action, payloadShape): boolean
	if not hasAction(payloadShape, action) then -- inferred equivalent call
		return false
	end

	if hasAll(p, payloadShape.required) and not hasAny(p, payloadShape.forbidden) then -- inferred equivalent call
		local anyOf = payloadShape.anyOf

		if anyOf == nil then
			return true
		end

		for _, v in anyOf do
			if p[v] ~= nil then
				return true
			end
		end

		return false
	end

	return false
end

local function checkUnifiedEventFields(p): boolean
	if not hasValidValues(p) then
		return false
	end

	for _, payloadShape in UnifiedEventTypes.PayloadShapes do
		if matchesShape(p, p.action, payloadShape) then
			return true
		end
	end

	return false
end

return checkUnifiedEventFields
