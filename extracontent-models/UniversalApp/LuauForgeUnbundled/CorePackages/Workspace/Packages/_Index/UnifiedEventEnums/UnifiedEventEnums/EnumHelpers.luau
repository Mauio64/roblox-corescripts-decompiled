return {
	nameTyped = function(p2)
		return p2
	end,
	validator = function(items)
		local set = {}

		for k, item in items do
			set[item] = true
		end

		return function(value)
			if type(value) == "number" and set[value] then
				return value
			end

			return nil
		end
	end
}
