local parent = script:FindFirstAncestor("Moments").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)
local MomentsCommon = require(parent.MomentsCommon)

local View = Foundation.View
local Enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences

local v = { dampingRatio = 0.9, frequency = 6 }

local function MomentSearchDesktopPopover(props)
	local v2 = Foundation.Hooks.useTokens()
	local reducedMotion = usePreferences().reducedMotion
	local v3 = MomentsCommon.Hooks.useScreenSize()
	local size_1200 = v2.Size.Size_1200
	local size_600 = v2.Size.Size_600
	local size_600_2 = v2.Size.Size_600

	local size_900 = v2.Size.Size_900
	local v4 = math.clamp(v3.X * 0.625, math.min(712, (math.max(0, v3.X - size_1200))), 1500)

	local v5 = v2.Size.Size_200 + v2.Size.Size_600
	local v6 = math.max(72, v3.Y - size_600 - size_600_2)

	local v7 = (props.contentHeight or 0) + v5

	if not props.fillAvailable then
		v6 = math.clamp(math.max(v7, 72), 72, v6)
	end

	local v8, v9 = ReactOtter.useAnimatedBinding(72)
	React.useEffect(function()
		if reducedMotion then
			v9(ReactOtter.instant(v6))
		else
			v9(ReactOtter.spring(v6, v))
		end
	end, { v6, reducedMotion, v9 })

	local v10, v11 = ReactOtter.useAnimatedBinding(0)
	React.useEffect(function()
		if reducedMotion then
			v11(ReactOtter.instant(1))
		else
			v11(ReactOtter.spring(1, v))
		end
	end, { reducedMotion, v11 })

	local mapped = v8:map(function(p: number)
		return UDim2.fromOffset(v4, p)
	end)

	local mapped2 = v10:map(function(p: number)
		local scrim = v2.Color.Common.Scrim
		return {
			Color3 = scrim.Color3,
			Transparency = 1 - (1 - scrim.Transparency) * p
		}
	end)

	return React.createElement(View, {
		tag = "size-full",
		testId = "--moments-search-desktop-popover"
	}, {
		Scrim = React.createElement(View, {
			tag = "size-full",
			ZIndex = 1,
			backgroundStyle = mapped2,
			onActivated = props.onDismiss,
			stateLayer = { affordance = Enums.StateLayerAffordance.None },
			testId = "--moments-search-desktop-scrim"
		}),
		Panel = React.createElement(View, {
			ZIndex = 2,
			Position = UDim2.new(0.5, 0, 0, size_600),
			Size = mapped,
			padding = {
				top = UDim.new(0, v2.Size.Size_200),
				left = UDim.new(0, size_900),
				right = UDim.new(0, size_900),
				bottom = UDim.new(0, v2.Size.Size_600)
			},
			tag = {
				["shadow-raised-100"] = true,
				["anchor-top-center"] = true,
				["radius-large"] = true,
				clip = true,
				["bg-surface-0"] = true
			},
			testId = "--moments-search-desktop-panel"
		}, {
			ClickSink = React.createElement(View, {
				tag = "size-full",
				ZIndex = 0,
				onActivated = function() end,
				stateLayer = { affordance = Enums.StateLayerAffordance.None }
			}),
			Body = React.createElement(View, { tag = "size-full col", ZIndex = 1 }, props.children)
		})
	})
end

return MomentSearchDesktopPopover
