local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactOtter")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")

local view = Foundation.View
local enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences

local v5 = { dampingRatio = 0.9, frequency = 6 }

local function MomentSearchDesktopPopover(props)
	local v6 = Foundation.Hooks.useTokens()
	local reducedMotion = usePreferences().reducedMotion
	local v7 = MomentsCommon.Hooks.useScreenSize()
	local size_1200 = v6.Size.Size_1200
	local size_600 = v6.Size.Size_600
	local size_600_2 = v6.Size.Size_600

	local size_900 = v6.Size.Size_900
	local v8 = math.clamp(v7.X * 0.625, math.min(712, (math.max(0, v7.X - size_1200))), 1500)

	local v9 = v6.Size.Size_200 + v6.Size.Size_600
	local v10 = math.max(72, v7.Y - size_600 - size_600_2)

	local v11 = (props.contentHeight or 0) + v9

	if not props.fillAvailable then
		v10 = math.clamp(math.max(v11, 72), 72, v10)
	end

	local v12, v13 = ReactOtter.useAnimatedBinding(72)
	React.useEffect(function()
		if reducedMotion then
			v13(ReactOtter.instant(v10))
		else
			v13(ReactOtter.spring(v10, v5))
		end
	end, { v10, reducedMotion, v13 })

	local v14, v15 = ReactOtter.useAnimatedBinding(0)
	React.useEffect(function()
		if reducedMotion then
			v15(ReactOtter.instant(1))
		else
			v15(ReactOtter.spring(1, v5))
		end
	end, { reducedMotion, v15 })

	local mapped = v12:map(function(p2)
		return UDim2.fromOffset(v8, p2)
	end)

	local mapped2 = v14:map(function(p2)
		local scrim = v6.Color.Common.Scrim
		return {
			Color3 = scrim.Color3,
			Transparency = 1 - (1 - scrim.Transparency) * p2
		}
	end)

	return React.createElement(view, {
		tag = "size-full",
		testId = "--moments-search-desktop-popover"
	}, {
		Scrim = React.createElement(view, {
			tag = "size-full",
			ZIndex = 1,
			backgroundStyle = mapped2,
			onActivated = props.onDismiss,
			stateLayer = { affordance = enums.StateLayerAffordance.None },
			testId = "--moments-search-desktop-scrim"
		}),
		Panel = React.createElement(view, {
			ZIndex = 2,
			Position = UDim2.new(0.5, 0, 0, size_600),
			Size = mapped,
			padding = {
				top = UDim.new(0, v6.Size.Size_200),
				left = UDim.new(0, size_900),
				right = UDim.new(0, size_900),
				bottom = UDim.new(0, v6.Size.Size_600)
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
			ClickSink = React.createElement(view, {
				tag = "size-full",
				ZIndex = 0,
				onActivated = function() end,
				stateLayer = { affordance = enums.StateLayerAffordance.None }
			}),
			Body = React.createElement(view, { tag = "size-full col", ZIndex = 1 }, props.children)
		})
	})
end

return MomentSearchDesktopPopover
