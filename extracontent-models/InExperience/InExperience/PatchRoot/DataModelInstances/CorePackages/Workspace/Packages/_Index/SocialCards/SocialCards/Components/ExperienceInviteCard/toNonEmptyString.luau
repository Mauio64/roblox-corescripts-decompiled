local function toNonEmptyString(value)
	if typeof(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

return toNonEmptyString
