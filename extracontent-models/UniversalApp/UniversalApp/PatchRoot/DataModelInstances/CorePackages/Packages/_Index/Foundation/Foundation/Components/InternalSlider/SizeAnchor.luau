local parent = script:FindFirstAncestor("Foundation").Parent

local React = require(parent.React)

local function SizeAnchor()
	return React.createElement("Frame", { Size = UDim2.new(), BackgroundTransparency = 1 })
end

return SizeAnchor
