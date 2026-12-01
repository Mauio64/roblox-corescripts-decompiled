local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local TurnWorkTelemetryContext = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/TurnWorkTelemetryContext")
local useStepRows = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows").useStepRows

local function useTurnStepCounterViewModel(p2)
	local v5 = React.useContext(TurnWorkTelemetryContext)
	local count = #useStepRows(p2.segment)
	local key = p2.segment.key
	React.useLayoutEffect(function()
		if v5 ~= nil then
			v5.setSegmentStepCount(key, count)
		end

		return function()
			if v5 ~= nil then
				v5.setSegmentStepCount(key, nil)
			end
		end
	end, { v5, key, count })
end

return useTurnStepCounterViewModel
