local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens

local module = require("@luauforge/deferred/hkM")
local module2 = require("@luauforge/deferred/hkS")
local module3 = require("@luauforge/deferred/hkT")
require("@luauforge/deferred/hkQ")

local function AnimationAutoplayContainer(props)
	local v5 = useTokens()
	local v6 = module3({
		preview = props.preview,
		isSelected = props.isSelected,
		animationPack = props.animationPack,
		cornerRadius = v5.Radius.Medium,
		pageGroup = props.pageGroup
	})

	local animationPack = props.animationPack
	local v7

	if animationPack and v6.showAnimationPackStates then
		v7 = React.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Visible = v6.isAnimationPackRunning,
			[React.Tag] = "data-testid=animation-pack-states-frame"
		}, {
			States = React.createElement(module, {
				bundleInfo = animationPack.bundleInfo,
				paddingTop = UDim.new(0, v5.Gap.XSmall),
				previewOnAvatar = animationPack.previewOnAvatar,
				isRunning = v6.isAnimationPackRunning,
				onAnimationChanged = v6.onAnimationPackStateChanged,
				onCycleFinished = v6.onAnimationPackCycleFinished
			})
		})
	end

	return React.createElement(module2, {
		frameRef = v6.frameRef,
		thumbnailRef = v6.thumbnailRef,
		stageHostRef = v6.stageHostRef,
		isShowingPreview = v6.isShowingPreview,
		overlay = v7
	}, props.children)
end

return AnimationAutoplayContainer
