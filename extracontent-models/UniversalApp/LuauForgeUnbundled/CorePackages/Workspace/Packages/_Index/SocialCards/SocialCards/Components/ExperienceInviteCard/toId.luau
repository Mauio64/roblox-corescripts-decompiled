local function toId(value)
	if typeof(value) == "number" then
		if value > 0 and value == math.floor(value) and value < 9007199254740992 then
			return (string.format("%d", value))
		end
	else
		if typeof(value) ~= "string" then
			return nil
		end

		if string.match(value, "^[1-9]%d*$") then
			return value
		end
	end

	return nil
end

return toId
