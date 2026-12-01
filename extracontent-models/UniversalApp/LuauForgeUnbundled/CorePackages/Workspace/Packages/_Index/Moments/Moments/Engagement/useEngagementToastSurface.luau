local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local GetNextToastCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/GetNextToastCoordinator")

local function useEngagementToastSurface(p2, p3)
	local v5 = React.useMemo(function()
		local signal, v6 = Signals.createSignal(false)
		return { get = signal, set = v6 }
	end, {})

	React.useEffect(function()
		v5.set(p3)
	end, { v5, p3 })

	React.useEffect(function()
		if p2 then
			return GetNextToastCoordinator(false).markSurfaceVisible(v5.get)
		end

		return nil
	end, { v5, p2 })
end

return useEngagementToastSurface
