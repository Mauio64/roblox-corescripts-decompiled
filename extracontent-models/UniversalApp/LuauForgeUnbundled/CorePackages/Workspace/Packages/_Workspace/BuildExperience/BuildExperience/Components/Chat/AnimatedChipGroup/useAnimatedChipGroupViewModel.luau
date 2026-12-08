local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Motion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Motion")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/AnimatedChipGroup/AnimatedChipGroupView")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")

local FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded")
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function useAnimatedChipGroupViewModel(data)
	local reducedMotion = usePreferences().reducedMotion
	local v5 = useTokens()
	local count = #data.chips
	local v6 = data.skeletonCount

	if FFlagBuildFTUXChipInfiniteScroll and FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded then
		local state, setState = React.useState(0)
		v6 = math.max(data.skeletonCount, state)
		React.useEffect(function()
			local v7 = data.skeletonCount == 1 and count > 0 and 1 or 0

			if state ~= v7 then
				setState(v7)
			end
		end, { data.skeletonCount, count, state })
	end

	local v7 = not (data.animateChips and count > 0) and 0 or (count - 1) * 0.15 + 0.25

	local v8, v9 = Motion.useMotion({
		seconds = not reducedMotion and 0 or v7
	})

	local current = React.useRef({ count = 0, startTimes = {}, duration = 0 }).current

	if count < current.count then
		current.count = 0
		current.startTimes = {}
		current.duration = 0
	end

	if data.animateChips then
		local v10 = reducedMotion and current.duration == 0 and 0 or v8.seconds:getValue()

		for i = current.count + 1, count do
			local startTime = current.startTimes[i - 1]
			local startTimes = current.startTimes
			local v11 = if startTime == nil then v10 else math.max(v10, startTime + 0.15)
			startTimes[i] = v11
		end

		if current.count < count then
			current.duration = current.startTimes[count] + 0.25
		end
	end

	current.count = count
	local v10 = not data.animateChips and 0 or current.duration

	React.useEffect(function()
		local v11 = math.max(0, v10 - v8.seconds:getValue())
		v9(Motion.createState({ seconds = v10 }, {
			default = Motion.transition({
				duration = reducedMotion and 0 or v11,
				easingStyle = Enum.EasingStyle.Linear
			})
		}))
	end, { v9, v10, reducedMotion, v8.seconds })

	local v11 = {}

	for k in data.chips do
		local v12 = current.startTimes[k] or 0
		v11[k] = {
			hasStarted = v8.seconds:map(function(p2): boolean
				return not data.animateChips or v12 <= p2
			end),
			groupTransparency = v8.seconds:map(function(p2)
				if data.animateChips then
					return 1 - math.clamp((p2 - v12) / 0.25, 0, 1)
				end

				return 0
			end)
		}
	end

	return {
		chips = data.chips,
		chipGroupRef = data.chipGroupRef,
		chipAnimationStates = v11,
		skeletonCount = v6,
		tokens = v5
	}
end

return useAnimatedChipGroupViewModel
