local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local TurnWorkTelemetryContext = require(BuildExperience.Chat.TurnWorkTelemetryContext)
local useStepRows = require(script.Parent.useStepRows)
local useStepRows2 = useStepRows.useStepRows

local function useTurnStepCounterViewModel(p)
	local v = React.useContext(TurnWorkTelemetryContext)
	local count = #useStepRows2(p.segment)
	local key = p.segment.key
	React.useLayoutEffect(function()
		if v ~= nil then
			v.setSegmentStepCount(key, count)
		end

		return function()
			if v ~= nil then
				v.setSegmentStepCount(key, nil)
			end
		end
	end, { v, key, count })
end

return useTurnStepCounterViewModel
