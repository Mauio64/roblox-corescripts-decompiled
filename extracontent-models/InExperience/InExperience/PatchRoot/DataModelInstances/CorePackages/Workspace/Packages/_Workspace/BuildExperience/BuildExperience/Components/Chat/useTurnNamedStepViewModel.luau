local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local useStepRows = require(script.Parent.useStepRows)

local useStepRows2 = useStepRows.useStepRows

local function useTurnNamedStepViewModel(p)
	local key = p.segment.key
	local onNamedStep = p.onNamedStep
	local v = useStepRows2(p.segment)
	local namedStep = useStepRows.getNamedStep(key, v)
	local key2

	if namedStep == nil then
		key2 = nil
	else
		key2 = namedStep.key
	end

	local title

	if namedStep == nil then
		title = nil
	else
		title = namedStep.title
	end

	local isRunning

	if namedStep == nil then
		isRunning = nil
	else
		isRunning = namedStep.isRunning
	end

	local isFailed

	if namedStep == nil then
		isFailed = nil
	else
		isFailed = namedStep.isFailed
	end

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
