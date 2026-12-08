local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local CellLabel = require(script.Parent.CellLabel)
local Constants = require(script.Parent.Parent.Constants)

local function InfoBanner(props)
	local createElement = Roact.createElement
	local v = {
		Size = UDim2.new(1, 0, 0, 20),
		AutomaticSize = 0,
		LayoutOrder = 0,
		BackgroundColor3 = 0,
		BorderSizePixel = 0
	}
	local automaticSize

	if props.autoHeight then
		automaticSize = Enum.AutomaticSize.Y
	end

	v.AutomaticSize = automaticSize
	v.LayoutOrder = props.layoutOrder
	v.BackgroundColor3 = Constants.Color.TextBoxGray

	local v2 = {
		Accent = Roact.createElement("Frame", {
			Size = UDim2.new(0, 2, 1, 0),
			BackgroundColor3 = Constants.Color.HighlightBlue,
			BorderSizePixel = 0
		}),
		Label = 0
	}

	local createElement2 = Roact.createElement
	local v3 = {
		text = props.text,
		size = UDim2.new(1, -10, props.autoHeight and 0 or 1, 0),
		automaticSize = 0,
		pos = 0
	}
	local automaticSize2

	if props.autoHeight then
		automaticSize2 = Enum.AutomaticSize.Y
	end

	v3.automaticSize = automaticSize2
	v3.pos = UDim2.new(0, 10, 0, 0)
	v2.Label = createElement2(CellLabel, v3)
	return createElement("Frame", v, v2)
end

return InfoBanner
