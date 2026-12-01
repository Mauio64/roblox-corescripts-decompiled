local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Motion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Motion")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AnimatedChipGroup/AnimatedChipGroupView")
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function useAnimatedChipGroupViewModel(data)
	local reducedMotion = usePreferences().reducedMotion
	local v5 = useTokens()
	local count = #data.chips
	local v6 = not (data.animateChips and count > 0) and 0 or (count - 1) * 0.15 + 0.25

	local v7, v8 = Motion.useMotion({
		seconds = not reducedMotion and 0 or v6
	})

	local current = React.useRef({ count = 0, startTimes = {}, duration = 0 }).current

	if count < current.count then
		current.count = 0
		current.startTimes = {}
		current.duration = 0
	end

	if data.animateChips then
		local v9 = reducedMotion and current.duration == 0 and 0 or v7.seconds:getValue()

		for i = current.count + 1, count do
			local startTime = current.startTimes[i - 1]
			local startTimes = current.startTimes
			local v10 = if startTime == nil then v9 else math.max(v9, startTime + 0.15)
			startTimes[i] = v10
		end

		if current.count < count then
			current.duration = current.startTimes[count] + 0.25
		end
	end

	current.count = count
	local v9 = not data.animateChips and 0 or current.duration

	React.useEffect(function()
		local v10 = math.max(0, v9 - v7.seconds:getValue())
		v8(Motion.createState({ seconds = v9 }, {
			default = Motion.transition({
				duration = reducedMotion and 0 or v10,
				easingStyle = Enum.EasingStyle.Linear
			})
		}))
	end, { v8, v9, reducedMotion, v7.seconds })

	local v10 = {}

	for k in data.chips do
		local v11 = current.startTimes[k] or 0
		v10[k] = {
			hasStarted = v7.seconds:map(function(p2): boolean
				return not data.animateChips or v11 <= p2
			end),
			groupTransparency = v7.seconds:map(function(p2)
				if data.animateChips then
					return 1 - math.clamp((p2 - v11) / 0.25, 0, 1)
				end

				return 0
			end)
		}
	end

	return {
		chips = data.chips,
		chipGroupRef = data.chipGroupRef,
		chipAnimationStates = v10,
		skeletonCount = data.skeletonCount,
		tokens = v5
	}
end

return useAnimatedChipGroupViewModel
