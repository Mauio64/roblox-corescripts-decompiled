local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RobloxAppEnums").AppPage
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RoactNavigation")
local signal, v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals").createSignal(0)

local function useWebViewReturn(p2)
	React.useEffect(function()
		local v6 = p2.addListener(RoactNavigation.Events.Action, function(p3)
			local lastState = p3.lastState

			if lastState and lastState.routeName == appPage.GenericWebPage then
				v5(signal(false) + 1)
			end
		end)
		return function()
			v6.remove()
		end
	end, { p2 })
	return signal
end

return useWebViewReturn
