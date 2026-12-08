local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Constants = require(script.Parent.Parent.Parent.Constants)

local function FoundationHeapCell(props)
	local v = Constants.LuauHeapFormatting.ValueCellWidth

	if props.column == 1 then
		v = 1 - v * (props.columnCount - 1)
	end

	return React.createElement(
		Foundation.View,
		{ Size = UDim2.fromScale(v, 1), tag = "padding-x-small clip", LayoutOrder = props.column },
		props.children or {
			Text = React.createElement(Foundation.Text, {
				Text = props.text,
				RichText = not props.isHeader,
				tag = "size-full text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default"
			})
		}
	)
end

return FoundationHeapCell
