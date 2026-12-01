local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
require(CorePackages.Packages.Foundation)
local itemCardAnimationStateIndicator = require("@luauforge/deferred/gXV").ItemCardComponents.ItemCardAnimationStateIndicator

require("@luauforge/bundled/dWI")

local module = require("@luauforge/deferred/hkN")
local module2 = require("@luauforge/deferred/hkP")

local function CatalogItemCardAnimationIndicatorContainer(props)
	local v5 = module(
		props.bundleInfo,
		module2 and {
			previewOnAvatar = props.previewOnAvatar,
			onAnimationChanged = props.onAnimationChanged,
			onCycleFinished = props.onCycleFinished,
			isRunning = props.isRunning
		} or nil
	)

	return React.createElement(itemCardAnimationStateIndicator, {
		states = v5.states,
		ZIndex = props.ZIndex,
		paddingTop = props.paddingTop,
		paddingBottom = props.paddingBottom,
		paddingLeft = props.paddingLeft,
		paddingRight = props.paddingRight
	})
end

return React.memo(CatalogItemCardAnimationIndicatorContainer)
