local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/fVP")
local module2 = require("@luauforge/bundled/fWY")
local module3 = require("@luauforge/bundled/fVR")

local v5 = if module3 then require("@luauforge/bundled/fVO") else nil

local function useSyncAppIconWithActiveUser(p2, p3, p4)
	React.useEffect(function()
		if not p4 or p2 <= 0 then
			return nil
		end

		local thread = task.defer(function()
			local v6 = module2(false).syncActiveUser(p2, p3, function(p5)
				return module.canUseAppIcon(p5, p3)
			end)

			if module3 and v6 then
				v5.reportAppIconChanged(p3, v6.appIcon, v6.reason)
			end
		end)
		return function()
			task.cancel(thread)
		end
	end, { p2, p3, p4 })
end

return useSyncAppIconWithActiveUser
