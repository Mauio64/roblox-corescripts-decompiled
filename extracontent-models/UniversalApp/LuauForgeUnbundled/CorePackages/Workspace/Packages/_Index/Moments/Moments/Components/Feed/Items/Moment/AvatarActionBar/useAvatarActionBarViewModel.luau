local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

local LocalizationService = game:GetService("LocalizationService")

local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

local createAppActiveDurationTimer = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/createAppActiveDurationTimer")
local useAvatarLook = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useAvatarLook")
local FeedContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedContext")
local MomentContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentContext")
local SignalActionType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Enums/SignalActionType")
local useMomentsHost = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/MomentsHostContext").useMomentsHost

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/AvatarActionBar/AvatarActionBar")

local fFlagAXEnableUnifiedLoggingAvatarMoment = SharedFlags.FFlagAXEnableUnifiedLoggingAvatarMoment
local fFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions
local fFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsHideUnavailableAvatarActionBar = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsHideUnavailableAvatarActionBar")
local FFlagMomentsAvatarActionBarOutfitThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsAvatarActionBarOutfitThumbnail")

local function getLookThumbnail(p2)
	return `rbxthumb://type=Look&id={p2}&w={150}&h={150}`
end

local function getOutfitThumbnail(p2)
	return `rbxthumb://type=Outfit&id={p2}&w={150}&h={150}&includeBackground=true`
end

local function useAvatarActionBarViewModel(p2)
	local store = MomentContext.useMoment().store
	local data = store.getData(false)
	local outfit = if fFlagMomentsRenderAvatarPostsInFeed and data.kind == "avatar" then data.outfit else nil
	local v5

	if data.kind == "experience" then
		v5 = data.outfitId
	else
		v5 = if not (outfit == nil or outfit.source.type ~= "outfit") then outfit.source.id else nil
	end

	local openAvatarLookTryOn = useMomentsHost().openAvatarLookTryOn
	local v6 = if fFlagMomentsAvatarRecommendationActions then FeedContext.useFeedOptional() else nil
	local v7 = useAvatarLook(v5)
	local v8 = useSignalState(store.getIsModerated)

	local v9 = outfit ~= nil
		and outfit.source.type == "look"
		and {
			lookId = outfit.source.id,
			totalPrice = outfit.price,
			itemCount = outfit.itemCount
		}
		or nil

	local v10 = v9 or v7.look
	local v11 = useLocalization({
		shop = "Feature.Avatar.Action.Shop",
		itemCount = {
			"Feature.Catalog.Label.TotalItemsParenthesis",
			itemCount = v10 == nil and 0 or v10.itemCount
		}
	})

	local lookId = if v10 ~= nil then v10.lookId else nil
	local v12 = {
		LayoutOrder = p2.LayoutOrder,
		hasLookError = 0,
		isLoading = 0,
		thumbnailImage = 0,
		priceText = 0,
		itemCountText = 0,
		shopText = 0,
		showShopButton = 0,
		isShopDisabled = 0,
		onShop = 0
	}
	local v13 = FFlagMomentsHideUnavailableAvatarActionBar

	if v13 then
		v13 = data.kind == "avatar" and v9 == nil and v7.status == "Unavailable"
	end

	v12.hasLookError = v13

	v12.isLoading = v9 == nil and v7.status ~= "Ready"
	local v15

	if FFlagMomentsAvatarActionBarOutfitThumbnail and v5 ~= nil then
		v15 = `rbxthumb://type=Outfit&id={v5}&w={150}&h={150}&includeBackground=true`
	elseif lookId ~= nil then
		v15 = `rbxthumb://type=Look&id={lookId}&w={150}&h={150}`
	end

	v12.thumbnailImage = v15

	local v16 = if v10 ~= nil and v10.totalPrice ~= nil then Localization.NumberLocalization.localize(
		v10.totalPrice,
		LocalizationService.RobloxLocaleId
	) else nil
	v12.priceText = v16

	v12.itemCountText = v11.itemCount
	v12.shopText = v11.shop
	v12.showShopButton = openAvatarLookTryOn ~= nil
	v12.isShopDisabled = v8
	function v12.onShop()
		if openAvatarLookTryOn ~= nil and lookId ~= nil then
			if fFlagMomentsAvatarRecommendationActions then
				local function logAvatarAction(p3, p4)
					local feedItemId = data.feedItemId

					if v6 == nil or feedItemId == nil or feedItemId == "" then
						return
					end

					local success, result = pcall(function()
						v6.logAction(
							p3,
							{
								itemId = feedItemId,
								tracingId = data.feedSessionId,
								contentType = data.contentType
							},
							p4
						)
					end)

					if not success then
						warn("Failed to log avatar recommendation action event", result)
					end
				end

				local v20 = if fFlagAXEnableUnifiedLoggingAvatarMoment then data.feedItemId else nil
				local v21 = if fFlagAXEnableUnifiedLoggingAvatarMoment then data.feedSessionId else nil
				openAvatarLookTryOn(lookId, {
					feedItemId = v20,
					feedSessionId = v21,
					outfitId = if fFlagAXEnableUnifiedLoggingAvatarMoment then v5 else nil,
					startDurationTimer = createAppActiveDurationTimer,
					onAvatarOutfitTryOn = function(p3)
						logAvatarAction(SignalActionType.AvatarOutfitTryOn, {
							avatarOutfitTryOnDurationSeconds = p3
						})
					end,
					onAvatarOutfitBuyScreenOpen = function(p3)
						logAvatarAction(SignalActionType.AvatarOutfitBuyScreenOpen, {
							avatarOutfitBuyScreenOpenDurationSeconds = p3
						})
					end,
					onPurchase = function(p3)
						logAvatarAction(SignalActionType.Purchase, p3 == nil and {} or {
							robuxSpent = p3
						})
					end
				})
			elseif fFlagAXEnableUnifiedLoggingAvatarMoment then
				openAvatarLookTryOn(lookId, {
					feedItemId = data.feedItemId,
					feedSessionId = data.feedSessionId,
					outfitId = v5
				})
			else
				openAvatarLookTryOn(lookId)
			end
		end
	end

	return v12
end

return useAvatarActionBarViewModel
