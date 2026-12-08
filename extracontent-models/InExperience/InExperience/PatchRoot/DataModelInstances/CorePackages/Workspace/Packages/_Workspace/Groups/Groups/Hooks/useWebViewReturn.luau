local parent = script:FindFirstAncestor("Groups").Parent
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
require(parent.Navigation)
local React = require(parent.React)
local RoactNavigation = require(parent.RoactNavigation)
local Signals = require(parent.Signals)

local signal, v = Signals.createSignal(0)

local function useWebViewReturn(p)
	React.useEffect(function()
		local v2 = p.addListener(RoactNavigation.Events.Action, function(p2)
			local lastState = p2.lastState

			if lastState and lastState.routeName == AppPage.GenericWebPage then
				v(signal(false) + 1)
			end
		end)
		return function()
			v2.remove()
		end
	end, { p })
	return signal
end

return useWebViewReturn
