local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

local color = Color3.new(1, 1, 1)

local function deduplicateColors(skinColors)
	local set = {}
	local result = {}

	for _, item in skinColors do
		local v = tostring(item)

		if set[v] then
			continue
		end

		table.insert(result, item)
		set[v] = true
	end

	return result
end

local function generateColorSequence(list)
	local count = #list
	local v = 1 / (count - 1 + 1.6)

	local colorSequenceKeypoints = {}

	for k, item in list do
		local v2 = k == 1 and 0 or k == count and 1 or (k - 1 + 0.8) * v

		table.insert(colorSequenceKeypoints, ColorSequenceKeypoint.new(v2, item))
	end

	return ColorSequence.new(colorSequenceKeypoints)
end

local function SkinColorSlot(p)
	local v = useTokens()

	local v2 = React.useMemo(function()
		return deduplicateColors(p.skinColors)
	end, { p.skinColors })

	local color2 = React.useMemo(function()
		if #v2 > 1 then
			return (generateColorSequence(v2))
		end

		return nil
	end, { v2 })

	if #v2 == 0 then
		return nil
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v3 = {
		tag = "position-center-center anchor-center-center radius-circle",
		Size = UDim2.fromScale(0.4, 0.4),
		backgroundStyle = 0,
		stroke = 0
	}

	local color3 = if color2 then color else v2[1]
	v3.backgroundStyle = { Color3 = color3, Transparency = 0 }

	v3.stroke = { Color = v.Color.System.Contrast.Color3, Thickness = 2 }
	local gradient

	if color2 then
		gradient = React.createElement("UIGradient", { Rotation = 45, Color = color2 })
	end

	return createElement(view, v3, { Gradient = gradient })
end

return SkinColorSlot
