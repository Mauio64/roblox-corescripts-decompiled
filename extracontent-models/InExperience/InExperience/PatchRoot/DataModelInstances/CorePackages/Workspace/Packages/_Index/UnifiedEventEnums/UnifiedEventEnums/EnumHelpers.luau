local EnumHelpers = {}

function EnumHelpers.nameTyped(p)
	return p
end

function EnumHelpers.validator(items)
	local set = {}

	for _, item in items do
		set[item] = true
	end

	return function(value: number?)
		if type(value) == "number" and set[value] then
			return value
		end

		return nil
	end
end

return EnumHelpers
