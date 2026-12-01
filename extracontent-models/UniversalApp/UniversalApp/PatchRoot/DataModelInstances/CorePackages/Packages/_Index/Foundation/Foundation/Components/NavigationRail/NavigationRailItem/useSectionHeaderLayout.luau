local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local useTokens = require(Foundation.Providers.Style.useTokens)

local function useSectionHeaderLayout(flag: boolean, object, p, flag2: boolean, p2: number?)
	local v = useTokens()

	local v2 = React.useMemo(function()
		if object == nil then
			return nil
		end

		return object:map(function(p3: number)
			return 1 - p3
		end)
	end, { object })

	local v3 = React.useMemo(function()
		if not flag or object == nil or p == nil then
			return nil
		end

		local size_1000 = v.Size.Size_1000
		return object:map(function(p3: number)
			local v3 = size_1000 * (1 - p3)

			if flag2 and p2 ~= nil then
				return UDim2.fromOffset(p2, v3)
			end

			return UDim2.new(1, 0, 0, v3)
		end)
	end, { flag, object, p, flag2, p2, v })

	local v4 = React.useMemo(function()
		if not flag or object == nil or p == nil then
			return nil
		end

		local v4 = v.Size.Size_200 * 2 + v.Stroke.Standard
		return object:map(function(p3: number)
			return UDim2.new(1, 0, 0, v4 * p3)
		end)
	end, { flag, object, p, v })

	if flag then
		return v2, v3, v4, v.Size.Size_1000
	end

	return v2, v3, v4, nil
end

return useSectionHeaderLayout
