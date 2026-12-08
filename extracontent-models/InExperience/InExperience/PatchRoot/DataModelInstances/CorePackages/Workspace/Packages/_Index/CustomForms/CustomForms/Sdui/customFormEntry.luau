local parent = script:FindFirstAncestor("CustomForms").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiInputDataUpdates = SduiSharedUtilities.SduiInputDataUpdates
local tutils = require(parent.tutils)
local SharedFlags = require(parent.SharedFlags)
local FFlagCustomFormFindFeedEntryForms = SharedFlags.FFlagCustomFormFindFeedEntryForms

local function isFormData(p, p2: string): boolean -- 4 equivalent calls inferred from this helper
	local form_definition

	if type(p) == "table" then
		form_definition = p.form_definition
	end

	return type(form_definition) == "table" and form_definition.form_id == p2
end

local function isForm(p, p2: string) -- 3 equivalent calls inferred from this helper
	return isFormData(p.custom_form, p2) -- inferred equivalent call
end

local function asTable(p) -- 9 equivalent calls inferred from this helper
	return if type(p) == "table" then p else nil
end

local function feedEntryInputData(item) -- 1 equivalent call inferred from this helper
	item = asTable(item) -- inferred equivalent call
	local input_data = item and item.input_data
	input_data = asTable(input_data) -- inferred equivalent call
	local kind = input_data and input_data.kind
	kind = asTable(kind) -- inferred equivalent call
	local value = kind and kind.value
	return asTable(value) -- inferred equivalent call
end

local function findFeedForm(items, p: string)
	items = asTable(items) -- inferred equivalent call

	if items == nil then
		return nil, nil
	end

	for k, item in items do
		local v = feedEntryInputData(item) -- inferred equivalent call

		if v and isForm(v, p) then -- inferred equivalent call
			return k, v.custom_form
		end
	end

	return nil, nil
end

local function replaceFeedForm(p, p2: string, callback)
	local feedForm, v = findFeedForm(p, p2)

	if feedForm == nil or v == nil then
		return nil
	end

	local custom_form = callback(v)

	if not isFormData(custom_form, p2) then -- inferred equivalent call
		return nil
	end

	local clone = table.clone(asTable(p[feedForm])) -- inferred equivalent call
	local clone2 = table.clone(asTable(clone.input_data)) -- inferred equivalent call
	local clone3 = table.clone(asTable(clone2.kind)) -- inferred equivalent call
	local clone4 = table.clone(asTable(clone3.value)) -- inferred equivalent call
	clone4.custom_form = custom_form
	clone3.value = clone4
	clone2.kind = clone3
	clone.input_data = clone2
	local clone5 = table.clone(p)
	clone5[feedForm] = clone
	return clone5
end

local function findForm(p: string, p2: string)
	local inputData = SduiInputDataUpdates.findInputData(p, function(p3)
		return isForm(p3, p2) -- inferred equivalent call
	end)

	if inputData then
		return inputData.custom_form
	end

	local v = FFlagCustomFormFindFeedEntryForms and SduiInputDataUpdates.findInputData(p, function(p3): boolean
		return findFeedForm(p3.entry_map, p2) ~= nil
	end)

	if not v then
		return nil
	end

	local _, v2 = findFeedForm(v.entry_map, p2)
	return v2
end

return {
	isFormData = isFormData,
	findForm = findForm,
	updateForm = function(p: string, p2: string, callback)
		if FFlagCustomFormFindFeedEntryForms then
			local form = findForm(p, p2)

			if form == nil then
				return false
			end

			local v = callback(form)

			if not isFormData(v, p2) then -- inferred equivalent call
				return false
			end

			if tutils.deepEqual(v, form) then
				return true
			end

			callback = function(_)
				return v
			end
		end

		local v = SduiInputDataUpdates.updateInputDataField(p, function(p3)
			return isForm(p3, p2) -- inferred equivalent call
		end, "custom_form", function(p3)
			local v = callback(p3)

			if isFormData(v, p2) then -- inferred equivalent call
				return v
			end

			return nil
		end)

		if v or not FFlagCustomFormFindFeedEntryForms then
			return v
		end

		return SduiInputDataUpdates.updateInputDataField(p, function(p3): boolean
			return findFeedForm(p3.entry_map, p2) ~= nil
		end, "entry_map", function(p3)
			return replaceFeedForm(p3, p2, callback)
		end)
	end
}
