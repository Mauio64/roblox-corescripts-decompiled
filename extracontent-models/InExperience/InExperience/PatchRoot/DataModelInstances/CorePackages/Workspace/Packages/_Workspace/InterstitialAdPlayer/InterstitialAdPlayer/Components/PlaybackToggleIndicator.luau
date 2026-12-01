local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)

local Icon = Foundation.Icon
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences

local v = { frequency = 4, dampingRatio = 1 }
local v2 = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }

local function PlaybackToggleIndicator(p)
	local v3 = useTokens()
	local reducedMotion = usePreferences().reducedMotion
	local state, setState = React.useState(false)
	local v4, v5 = ReactOtter.useAnimatedBinding(0)

	React.useEffect(function()
		if p.toggleCount == 0 then
			return
		end

		setState(true)
		local v6

		if reducedMotion then
			v6 = ReactOtter.instant(1)
		else
			v6 = ReactOtter.spring(1, v)
		end

		v5(v6)
		local thread = task.delay(0.8, function()
			local v7

			if reducedMotion then
				v7 = ReactOtter.instant(0)
			else
				v7 = ReactOtter.ease(0, v2)
			end

			v5(v7)
		end)
		local thread2 = task.delay(0.9500000000000001, function()
			setState(false)
		end)
		return function()
			task.cancel(thread)
			task.cancel(thread2)
		end
	end, { p.toggleCount, reducedMotion })

	if state then
		return React.createElement(View, {
			tag = "position-center-center anchor-center-center",
			Size = UDim2.fromOffset(64, 64),
			scale = v4:map(function(p2: number)
				return p2 * 0.25 + 0.75
			end),
			ZIndex = 3
		}, {
			Circle = React.createElement(View, {
				tag = "row align-x-center align-y-center size-full radius-circle clip bg-over-media-0",
				GroupTransparency = v4:map(function(p2: number)
					return 1 - p2
				end)
			}, {
				Glyph = React.createElement(Icon, {
					name = p.isPlaying and "pause-large" or "play-large",
					size = IconSize.Large,
					style = v3.Color.Content.Emphasis
				})
			})
		})
	end

	return nil
end

return PlaybackToggleIndicator
