local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local parent = AvatarExperienceInspectAndBuy.Parent
local React = require(parent.React)
local RobloxSubscriptionPurchaseApp = require(parent.RobloxSubscriptionPurchaseApp)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies
local SignalsReact = require(parent.SignalsReact)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
require(AvatarExperienceInspectAndBuy.Types)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

local SharedFlags = require(parent.SharedFlags)
local FFlagEnablePlusReferralEntrypointTelemetry = SharedFlags.FFlagEnablePlusReferralEntrypointTelemetry

local function useRobloxPlusUpsell(p)
	local v = SignalsReact.useSignalState(RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get().getHasRobloxSubscription)

	local v2 = useLocalization({ getRobloxPlus = "Feature.RobloxSubscription.Title.GetBlackbird" })

	local onActivated = React.useCallback(function()
		RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
			nil,
			nil,
			nil,
			RobloxSubscriptionPurchaseApp.SurfaceName.AvatarSpawnEffects,
			RobloxSubscriptionPurchaseApp.SurfaceContext.InGame,
			nil,
			FFlagEnablePlusReferralEntrypointTelemetry and {
				entrypoint = RobloxSubscriptionPurchaseApp.Entrypoint.InspectAndBuy
			} or nil
		)
	end, {})

	return React.useMemo(function()
		if
			p
			and p.isPlusExclusive
			and getPriceStatus(p) ~= PriceStatus.Owned
			and not (v or getAppFeaturePolicies().getDisableBlackbirdEntrypoints())
		then
			return { text = v2.getRobloxPlus, onActivated = onActivated }
		end

		return nil
	end, { p, v, v2, onActivated })
end

return useRobloxPlusUpsell
