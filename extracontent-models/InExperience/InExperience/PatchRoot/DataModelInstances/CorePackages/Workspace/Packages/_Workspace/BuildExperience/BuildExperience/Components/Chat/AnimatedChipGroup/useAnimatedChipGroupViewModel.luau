local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Motion = require(parent.Motion)
local React = require(parent.React)

require(script.Parent.AnimatedChipGroupView)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)

local FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded = require(BuildExperience.Flags.FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded)
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function useAnimatedChipGroupViewModel(data)
	local reducedMotion = usePreferences().reducedMotion
	local tokens = useTokens()
	local count = #data.chips
	local skeletonCount = data.skeletonCount

	if FFlagBuildFTUXChipInfiniteScroll and FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded then
		local state, setState = React.useState(0)
		skeletonCount = math.max(data.skeletonCount, state)
		React.useEffect(function()
			local v = data.skeletonCount == 1 and count > 0 and 1 or 0

			if state ~= v then
				setState(v)
			end
		end, { data.skeletonCount, count, state })
	end

	local v = not (data.animateChips and count > 0) and 0 or (count - 1) * 0.15 + 0.25

	local v2, v3 = Motion.useMotion({
		seconds = not reducedMotion and 0 or v
	})

	local current = React.useRef({ count = 0, startTimes = {}, duration = 0 }).current

	if count < current.count then
		current.count = 0
		current.startTimes = {}
		current.duration = 0
	end

	if data.animateChips then
		local v4 = reducedMotion and current.duration == 0 and 0 or v2.seconds:getValue()

		for i = current.count + 1, count do
			local startTime = current.startTimes[i - 1]
			local startTimes = current.startTimes
			local v5

			if startTime == nil then
				v5 = v4
			else
				v5 = math.max(v4, startTime + 0.15)
			end

			startTimes[i] = v5
		end

		if current.count < count then
			current.duration = current.startTimes[count] + 0.25
		end
	end

	current.count = count
	local seconds = not data.animateChips and 0 or current.duration

	React.useEffect(function()
		local v4 = math.max(0, seconds - v2.seconds:getValue())
		v3(Motion.createState({ seconds = seconds }, {
			default = Motion.transition({
				duration = reducedMotion and 0 or v4,
				easingStyle = Enum.EasingStyle.Linear
			})
		}))
	end, { v3, seconds, reducedMotion, v2.seconds })

	local chipAnimationStates = {}

	for k in data.chips do
		local v4 = current.startTimes[k] or 0
		chipAnimationStates[k] = {
			hasStarted = v2.seconds:map(function(p: number): boolean
				return not data.animateChips or v4 <= p
			end),
			groupTransparency = v2.seconds:map(function(p: number)
				if data.animateChips then
					return 1 - math.clamp((p - v4) / 0.25, 0, 1)
				end

				return 0
			end)
		}
	end

	return {
		chips = data.chips,
		chipGroupRef = data.chipGroupRef,
		chipAnimationStates = chipAnimationStates,
		skeletonCount = skeletonCount,
		tokens = tokens
	}
end

return useAnimatedChipGroupViewModel
