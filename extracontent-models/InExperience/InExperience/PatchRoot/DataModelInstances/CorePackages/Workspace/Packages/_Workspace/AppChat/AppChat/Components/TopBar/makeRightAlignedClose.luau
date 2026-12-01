local parent = script:FindFirstAncestor("AppChat").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local function makeRightAlignedClose(callback, callback2)
	return function()
		local content

		if callback then
			content = callback()
		end

		if content then
			return React.createElement(Foundation.View, {
				tag = "row align-y-center gap-xsmall auto-xy"
			}, {
				Actions = React.createElement(
					Foundation.View,
					{ tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1 },
					{ Content = content }
				),
				CloseButton = React.createElement(Foundation.View, {
					tag = "auto-xy",
					LayoutOrder = 2
				}, {
					Button = callback2()
				})
			})
		end

		return callback2()
	end
end

return makeRightAlignedClose
