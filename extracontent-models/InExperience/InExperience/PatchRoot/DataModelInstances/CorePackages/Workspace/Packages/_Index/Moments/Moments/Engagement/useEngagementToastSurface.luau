local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)

local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)

local function useEngagementToastSurface(flag: boolean, flag2: boolean)
	local v = React.useMemo(function()
		local signal, set = Signals.createSignal(false)
		return { get = signal, set = set }
	end, {})

	React.useEffect(function()
		v.set(flag2)
	end, { v, flag2 })

	React.useEffect(function()
		if flag then
			return GetNextToastCoordinator(false).markSurfaceVisible(v.get)
		end

		return nil
	end, { v, flag })
end

return useEngagementToastSurface
