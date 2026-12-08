local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local summarizeSteps = require(BuildExperience.Telemetry.summarizeSteps)
local useStepRows = require(script.Parent.useStepRows)
local useStepRows2 = useStepRows.useStepRows

local function useTurnStepCounterViewModel(p)
	local v = React.useContext(TurnWorkTelemetryContext)
	local v2 = useStepRows2(p.segment)
	local v3 = React.useMemo(function()
		return summarizeSteps.summarizeSteps(v2)
	end, { v2 })
	local key = p.segment.key
	React.useLayoutEffect(function()
		if v ~= nil then
			v.setSegmentSteps(key, v3)
		end

		return function()
			if v ~= nil then
				v.setSegmentSteps(key, nil)
			end
		end
	end, { v, key, v3 })
end

return useTurnStepCounterViewModel
