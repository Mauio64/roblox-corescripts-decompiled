local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/AppNavBar")

local function createNavBarChromeAdapter(options)
	local v5 = options or {}

	local visibilityControl = v5.visibilityControl or AppNavBar.VisibilityControl
	local v6 = (v5.isScrollAwayEnabled or AppNavBar.getScrollAwayEnabled)()

	return {
		isEnabled = v6,
		setVisible = function(p2)
			if not v6 then
				return
			end

			if p2 then
				visibilityControl.show()
			else
				visibilityControl.hide()
			end
		end,
		dispose = function()
			if not v6 then
				return
			end

			visibilityControl.show()
		end,
		followDrag = function(p2)
			local onTouchMoved = visibilityControl.onTouchMoved

			if v6 and onTouchMoved ~= nil then
				onTouchMoved(p2)
			end
		end
	}
end

return createNavBarChromeAdapter
