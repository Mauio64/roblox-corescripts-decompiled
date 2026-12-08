local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local Signals = require(parent.Signals)
local SharedFlags = require(parent.SharedFlags)
local InExperienceOffers = require(parent.InExperienceOffers)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local FFlagEnableFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableFreeTrialBlueDot)
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)

local function initShopGlobalIcon()
	if not FFlagEnableExperienceShopGlobalIcon then
		return nil
	end

	local shopGlobalIconStore = GetShopGlobalIconStore(false)

	local v = nil
	v = Signals.createEffect(function(p)
		local v2 = getInExperienceShopStore(false)

		if v2.getLoading(p) or not v2.getGlobalIconBackendEnabled(p) then
			return
		end

		shopGlobalIconStore.setEnabled(true)

		if FFlagOfferNotifyOnGlobalIcon then
			InExperienceOffers.getOffersStore(false).setInExperienceShopGlobalIconAvailable(true)
		end

		if not FFlagOfferNotifyOnGlobalIcon then
			shopGlobalIconStore.setStatusIndicatorEnabled(v2.getGlobalIconHasNewOffers(p))
		end

		task.defer(function()
			if v then
				v()
				v = nil
			end
		end)
	end)
	local v2

	if FFlagOfferNotifyOnGlobalIcon then
		v2 = Signals.createEffect(function(p)
			local offerNotificationShownWithEnum = InExperienceOffers.getOffersStore(p).getOfferNotificationShownWithEnum(p)
			shopGlobalIconStore.setStatusIndicatorEnabled(offerNotificationShownWithEnum == InExperienceOffers.NotificationLocation.GlobalIcon)
		end)
	else
		v2 = nil
	end

	local v3

	if FFlagEnableFreeTrialBlueDot then
		local submitFreeTrialBlueDot = require(InExperienceShop.submitFreeTrialBlueDot)
		v3 = Signals.createEffect(function(p)
			local shopIconBlueDotShowing = submitFreeTrialBlueDot.isShopIconBlueDotShowing(p)
			shopGlobalIconStore.setFreeTrialStatusIndicatorEnabled(shopIconBlueDotShowing)

			if shopIconBlueDotShowing then
				submitFreeTrialBlueDot.reportMounted()
				submitFreeTrialBlueDot.reportViewed()
			end
		end)
	else
		v3 = nil
	end

	return function()
		if v then
			v()
			v = nil
		end

		if v2 then
			v2()
			v2 = nil
		end

		if v3 then
			v3()
			v3 = nil
			shopGlobalIconStore.setFreeTrialStatusIndicatorEnabled(false)
		end

		if FFlagOfferNotifyOnGlobalIcon then
			InExperienceOffers.getOffersStore(false).setInExperienceShopGlobalIconAvailable(false)
		end
	end
end

return initShopGlobalIcon
