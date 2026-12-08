local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local function usePlaceholderTileKeys(items, callback)
	local ref = React.useRef({})
	local ref2 = React.useRef(0)

	local result = {}
	local v5 = {}

	for k, item in items do
		local v6 = callback(item)
		local v7 = ref.current[k]
		local v8

		if v7 and (v7.itemId == nil or v7.itemId == v6) then
			v8 = v7.key
		elseif v6 == nil then
			ref2.current += 1
			v8 = `placeholder-{ref2.current}`
		else
			v8 = `item-{v6}-{k}`
		end

		result[k] = v8
		v5[k] = { key = v8, itemId = v6 }
	end

	React.useLayoutEffect(function()
		ref.current = v5
	end)

	return result
end

return usePlaceholderTileKeys
