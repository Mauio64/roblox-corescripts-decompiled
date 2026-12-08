local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")
local summarizeSteps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/summarizeSteps")
local useStepRows = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows").useStepRows

local function useTurnStepCounterViewModel(p2)
	local v5 = React.useContext(TurnWorkTelemetryContext)
	local v6 = useStepRows(p2.segment)
	local v7 = React.useMemo(function()
		return summarizeSteps.summarizeSteps(v6)
	end, { v6 })
	local key = p2.segment.key
	React.useLayoutEffect(function()
		if v5 ~= nil then
			v5.setSegmentSteps(key, v7)
		end

		return function()
			if v5 ~= nil then
				v5.setSegmentSteps(key, nil)
			end
		end
	end, { v5, key, v7 })
end

return useTurnStepCounterViewModel
