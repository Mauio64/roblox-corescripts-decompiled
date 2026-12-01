local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/React")
local RobloxSubscriptionPurchaseApp = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/RobloxSubscriptionPurchaseApp")
local getAppFeaturePolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/UniversalAppPolicy").getAppFeaturePolicies
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/SignalsReact")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/Localization").Hooks.useLocalization
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Types")
local PriceStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Enums/PriceStatus")
local getPriceStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/AvatarExperienceInspectAndBuy/Utils/getPriceStatus")

local fFlagEnablePlusReferralEntrypointTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceInspectAndBuy/SharedFlags").FFlagEnablePlusReferralEntrypointTelemetry

local function useRobloxPlusUpsell(p2)
	local v5 = SignalsReact.useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)

	local v6 = useLocalization({
		getRobloxPlus = "Feature.RobloxSubscription.Title.GetBlackbird"
	})

	local v7 = React.useCallback(function()
		RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
			nil,
			nil,
			nil,
			RobloxSubscriptionPurchaseApp.SurfaceName.AvatarSpawnEffects,
			RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
			nil,
			fFlagEnablePlusReferralEntrypointTelemetry and {
				entrypoint = RobloxSubscriptionPurchaseApp.Entrypoint.InspectAndBuy
			} or nil
		)
	end, {})

	return React.useMemo(function()
		if
			p2
			and p2.isPlusExclusive
			and getPriceStatus(p2) ~= PriceStatus.Owned
			and not (v5 or getAppFeaturePolicies().getDisableBlackbirdEntrypoints())
		then
			return { text = v6.getRobloxPlus, onActivated = v7 }
		end

		return nil
	end, { p2, v5, v6, v7 })
end

return useRobloxPlusUpsell
