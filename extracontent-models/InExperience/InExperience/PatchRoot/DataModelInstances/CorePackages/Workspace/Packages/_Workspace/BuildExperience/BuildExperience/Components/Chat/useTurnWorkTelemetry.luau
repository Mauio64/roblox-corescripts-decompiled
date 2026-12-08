local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
local chatOpenTelemetry = CreatorAgentChat.chatOpenTelemetry

local createTurnWorkTelemetry = require(BuildExperience.Telemetry.createTurnWorkTelemetry)
require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function useTurnWorkTelemetry(flag: boolean, flag2: boolean, current, value)
	local ref = React.useRef(current)
	ref.current = current

	local v = React.useMemo(function()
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
		if flag2 then
			v.start()
		end

		return nil
	end, { v, flag2 })

	React.useLayoutEffect(function(): nil
		if flag then
			v.markTurnDone()
		end

		return nil
	end, { v, flag })

	React.useEffect(function(): nil
		if flag then
			v.finish(value or "completed")
		end

		return nil
	end, { v, flag, value })

	React.useEffect(function()
		return function()
			v.finish("left")
		end
	end, { v })

	return v
end

return useTurnWorkTelemetry
