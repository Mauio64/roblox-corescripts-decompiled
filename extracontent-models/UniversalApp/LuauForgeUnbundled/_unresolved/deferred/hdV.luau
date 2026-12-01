local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/fQR")
local robloxSubscriptionFlowCompleteReason = module.RobloxSubscriptionFlowCompleteReason
local surfaceName = module.SurfaceName
local surfaceContext = module.SurfaceContext

local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation

return function(props)
	local v5 = useNavigation()

	React.useEffect(function()
		local initiateRobloxSubscriptionPurchase = module.initiateRobloxSubscriptionPurchase(
			props.purchaseUIOptions,
			{
				onCtaOverride = props.onCtaOverride,
				onFlowComplete = function(p2)
					if p2 == robloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
						if props.onSuccess then
							props.onSuccess()
						else
							v5.goBack()
						end
					elseif
						p2 == robloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed
						and props.onFailure
					then
						props.onFailure()
					elseif props.onCancel then
						props.onCancel()
					else
						v5.goBack()
					end
				end
			},
			nil,
			props.surfaceName or surfaceName.Unspecified,
			props.surfaceContext or surfaceContext.Unspecified,
			nil,
			props.analyticsContext
		)

		return function()
			if initiateRobloxSubscriptionPurchase then
				initiateRobloxSubscriptionPurchase()
			end
		end
	end, {})

	return React.createElement(React.Fragment, {})
end
