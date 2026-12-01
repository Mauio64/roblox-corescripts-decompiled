local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")

local function makeRightAlignedClose(callback, callback2)
	return function()
		local v5 = if callback then callback() else nil

		if v5 then
			return React.createElement(Foundation.View, {
				tag = "row align-y-center gap-xsmall auto-xy"
			}, {
				Actions = React.createElement(
					Foundation.View,
					{ tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 1 },
					{ Content = v5 }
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
