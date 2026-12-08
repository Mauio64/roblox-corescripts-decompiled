local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/useStepRows")

local useStepRows = module2.useStepRows

local function useTurnNamedStepViewModel(p2)
	local key = p2.segment.key
	local onNamedStep = p2.onNamedStep
	local v5 = useStepRows(p2.segment)
	local namedStep = module2.getNamedStep(key, v5)
	local key2 = if namedStep ~= nil then namedStep.key else nil
	local title = if namedStep ~= nil then namedStep.title else nil
	local isRunning = if namedStep ~= nil then namedStep.isRunning else nil
	local isFailed = if namedStep ~= nil then namedStep.isFailed else nil
	React.useLayoutEffect(function()
		if key2 ~= nil and title ~= nil and isRunning ~= nil then
			onNamedStep(key, {
				segmentKey = key,
				key = key2,
				title = title,
				isRunning = isRunning,
				isFailed = isFailed
			})
		end

		return function()
			onNamedStep(key, nil)
		end
	end, { onNamedStep, key, key2, title, isRunning, isFailed })
end

return useTurnNamedStepViewModel
