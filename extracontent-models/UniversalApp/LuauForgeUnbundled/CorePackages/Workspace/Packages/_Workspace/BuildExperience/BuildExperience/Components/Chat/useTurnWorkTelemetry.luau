local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local chatOpenTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat").chatOpenTelemetry

local createTurnWorkTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/createTurnWorkTelemetry")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local function useTurnWorkTelemetry(p2, p3, current, value)
	local ref = React.useRef(current)
	ref.current = current

	local v5 = React.useMemo(function()
		local chatOpenIdForUniverse = chatOpenTelemetry.getChatOpenIdForUniverse(ref.current.universeId)
		return createTurnWorkTelemetry(function()
			local current2 = ref.current

			if current2.chatOpenId ~= nil or chatOpenIdForUniverse == nil then
				return current2
			end

			local clone = table.clone(current2)
			clone.chatOpenId = chatOpenIdForUniverse
			return clone
		end)
	end, {})

	React.useEffect(function(): nil
		if p3 then
			v5.start()
		end

		return nil
	end, { v5, p3 })

	React.useLayoutEffect(function(): nil
		if p2 then
			v5.markTurnDone()
		end

		return nil
	end, { v5, p2 })

	React.useEffect(function(): nil
		if p2 then
			v5.finish(value or "completed")
		end

		return nil
	end, { v5, p2, value })

	React.useEffect(function()
		return function()
			v5.finish("left")
		end
	end, { v5 })

	return v5
end

return useTurnWorkTelemetry
