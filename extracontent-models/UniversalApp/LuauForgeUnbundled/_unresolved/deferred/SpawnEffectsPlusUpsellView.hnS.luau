local CorePackages = game:GetService("CorePackages")

local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local module = require("@luauforge/deferred/hmt")

local fFlagAXSpawnEffectAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSpawnEffectAnalytics

local function SpawnEffectsPlusUpsellView(props)
	local createElement = React.createElement
	local view = Foundation.View
	local v5 = {
		tag = "col gap-medium size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
		ref = 0,
		testId = "SpawnEffectsPlusUpsell"
	}
	local v6 = if fFlagAXSpawnEffectAnalytics then props.impressionRef else nil
	v5.ref = v6
	return createElement(view, v5, {
		Header = React.createElement(module.BackgroundsPlusSectionHeader, {
			title = props.exclusiveWithPlusText,
			LayoutOrder = 1
		}),
		Banner = React.createElement(module.BackgroundsPlusSubscribeBanner, {
			message = props.upsellMessageText,
			actionText = props.subscribeText,
			onActivated = props.onSubscribeActivated,
			showPlusIcon = false,
			LayoutOrder = 2
		})
	})
end

return SpawnEffectsPlusUpsellView
