local sduiInputDataUpdates = require("@game/CorePackages/Workspace/Packages/_Workspace/CustomForms/SduiSharedUtilities").SduiInputDataUpdates
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/CustomForms/tutils")
local fFlagCustomFormFindFeedEntryForms = require("@game/CorePackages/Workspace/Packages/_Workspace/CustomForms/SharedFlags").FFlagCustomFormFindFeedEntryForms

local function isForm(p2, p3): boolean
	local custom_form = p2.custom_form
	local form_definition = if type(custom_form) == "table" then custom_form.form_definition else nil
	return type(form_definition) == "table" and form_definition.form_id == p3
end

local function asTable(p2)
	if type(p2) == "table" then
		return p2
	end

	return nil
end

local function feedEntryInputData(p2)
	if type(p2) ~= "table" then
		p2 = nil
	end

	local input_data = p2 and p2.input_data

	if type(input_data) ~= "table" then
		input_data = nil
	end

	local kind = input_data and input_data.kind

	if type(kind) ~= "table" then
		kind = nil
	end

	local value = kind and kind.value

	if type(value) == "table" then
		return value
	end

	return nil
end

local function findFeedForm(items, p2)
	if type(items) ~= "table" then
		items = nil
	end

	if items == nil then
		return nil, nil
	end

	for k, item in items do
		if type(item) ~= "table" then
			item = nil
		end

		local input_data = item and item.input_data

		if type(input_data) ~= "table" then
			input_data = nil
		end

		local kind = input_data and input_data.kind

		if type(kind) ~= "table" then
			kind = nil
		end

		local value = kind and kind.value

		if type(value) ~= "table" then
			value = nil
		end

		if not value then
			continue
		end

		local custom_form = value.custom_form
		local form_definition = if type(custom_form) == "table" then custom_form.form_definition else nil
		local v5 = type(form_definition) == "table" and form_definition.form_id == p2

		if v5 then
			return k, value.custom_form
		end
	end

	return nil, nil
end

local function replaceFeedForm(p2, p3, callback)
	local feedForm, v5 = findFeedForm(p2, p3)

	if feedForm == nil or v5 == nil then
		return nil
	end

	local v6 = callback(v5)
	local form_definition = if type(v6) == "table" then v6.form_definition else nil
	local v7 = type(form_definition) == "table" and form_definition.form_id == p3

	if not v7 then
		return nil
	end

	local clone = table.clone
	local v8 = p2[feedForm]

	if type(v8) ~= "table" then
		v8 = nil
	end

	local clone2 = clone(v8)
	local clone3 = table.clone
	local input_data = clone2.input_data

	if type(input_data) ~= "table" then
		input_data = nil
	end

	local clone4 = clone3(input_data)
	local clone5 = table.clone
	local kind = clone4.kind

	if type(kind) ~= "table" then
		kind = nil
	end

	local clone6 = clone5(kind)
	local clone7 = table.clone
	local value = clone6.value

	if type(value) ~= "table" then
		value = nil
	end

	local clone8 = clone7(value)
	clone8.custom_form = v6
	clone6.value = clone8
	clone4.kind = clone6
	clone2.input_data = clone4
	local clone9 = table.clone(p2)
	clone9[feedForm] = clone2
	return clone9
end

local function findForm(p2, p3)
	local inputData = sduiInputDataUpdates.findInputData(p2, function(p4): boolean
		local custom_form = p4.custom_form
		local form_definition = if type(custom_form) == "table" then custom_form.form_definition else nil
		return type(form_definition) == "table" and form_definition.form_id == p3
	end)

	if inputData then
		return inputData.custom_form
	end

	local v5 = fFlagCustomFormFindFeedEntryForms
		and sduiInputDataUpdates.findInputData(p2, function(p4): boolean
			return findFeedForm(p4.entry_map, p3) ~= nil
		end)

	if not v5 then
		return nil
	end

	local feedForm, v6 = findFeedForm(v5.entry_map, p3)
	return v6
end

return {
	isFormData = function(p2, p3): boolean
		local form_definition = if type(p2) == "table" then p2.form_definition else nil
		return type(form_definition) == "table" and form_definition.form_id == p3
	end,
	findForm = findForm,
	updateForm = function(p2, p3, callback)
		if fFlagCustomFormFindFeedEntryForms then
			local form = findForm(p2, p3)

			if form == nil then
				return false
			end

			local v5 = callback(form)
			local form_definition = if type(v5) == "table" then v5.form_definition else nil
			local v6 = type(form_definition) == "table" and form_definition.form_id == p3

			if not v6 then
				return false
			end

			if tutils.deepEqual(v5, form) then
				return true
			end

			callback = function(p4)
				return v5
			end
		end

		local v5 = sduiInputDataUpdates.updateInputDataField(p2, function(p4): boolean
			local custom_form = p4.custom_form
			local form_definition = if type(custom_form) == "table" then custom_form.form_definition else nil
			return type(form_definition) == "table" and form_definition.form_id == p3
		end, "custom_form", function(p4)
			local v6 = callback(p4)
			local v7 = p3
			local form_definition = if type(v6) == "table" then v6.form_definition else nil
			local v8 = type(form_definition) == "table" and form_definition.form_id == v7

			if v8 then
				return v6
			end

			return nil
		end)

		if v5 or not fFlagCustomFormFindFeedEntryForms then
			return v5
		end

		return sduiInputDataUpdates.updateInputDataField(p2, function(p4): boolean
			return findFeedForm(p4.entry_map, p3) ~= nil
		end, "entry_map", function(p4)
			return replaceFeedForm(p4, p3, callback)
		end)
	end
}
