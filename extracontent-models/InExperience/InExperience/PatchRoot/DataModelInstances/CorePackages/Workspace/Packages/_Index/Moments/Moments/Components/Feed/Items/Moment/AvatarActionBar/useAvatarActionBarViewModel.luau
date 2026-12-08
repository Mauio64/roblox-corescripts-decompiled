local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Localization = require(parent.Localization)
local SharedFlags = require(parent.SharedFlags)
local SignalsReact = require(parent.SignalsReact)

local LocalizationService = game:GetService("LocalizationService")

local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

local createAppActiveDurationTimer = require(Moments.Analytics.createAppActiveDurationTimer)
local useAvatarLook = require(Moments.Hooks.useAvatarLook)
local FeedContext = require(Moments.Components.Feed.FeedContext)
local MomentContext = require(script.Parent.Parent.MomentContext)
local SignalActionType = require(Moments.Enums.SignalActionType)
local MomentsHostContext = require(Moments.MomentsHostContext)
local useMomentsHost = MomentsHostContext.useMomentsHost

require(script.Parent.AvatarActionBar)

local FFlagAXEnableUnifiedLoggingAvatarMoment = SharedFlags.FFlagAXEnableUnifiedLoggingAvatarMoment
local FFlagMomentsAvatarRecommendationActions = SharedFlags.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsHideUnavailableAvatarActionBar = require(Moments.Flags.FFlagMomentsHideUnavailableAvatarActionBar)
local FFlagMomentsAvatarActionBarOutfitThumbnail = require(Moments.Flags.FFlagMomentsAvatarActionBarOutfitThumbnail)

local function getLookThumbnail(lookId: string) -- 1 equivalent call inferred from this helper
	return `rbxthumb://type=Look&id={lookId}&w={150}&h={150}`
end

local function getOutfitThumbnail(p: number) -- 1 equivalent call inferred from this helper
	return `rbxthumb://type=Outfit&id={p}&w={150}&h={150}&includeBackground=true`
end

local function useAvatarActionBarViewModel(p)
	local store = MomentContext.useMoment().store
	local data = store.getData(false)
	local outfit

	if FFlagMomentsRenderAvatarPostsInFeed and data.kind == "avatar" then
		outfit = data.outfit
	end

	local outfitId

	if data.kind == "experience" then
		outfitId = data.outfitId
	elseif outfit == nil or outfit.source.type ~= "outfit" then
		outfitId = nil
	else
		outfitId = outfit.source.id
	end

	local openAvatarLookTryOn = useMomentsHost().openAvatarLookTryOn
	local v

	if FFlagMomentsAvatarRecommendationActions then
		v = FeedContext.useFeedOptional()
	else
		v = nil
	end

	local v2 = useAvatarLook(outfitId)
	local isShopDisabled = useSignalState(store.getIsModerated)

	local v3 = outfit ~= nil
		and outfit.source.type == "look"
		and { lookId = outfit.source.id, totalPrice = outfit.price, itemCount = outfit.itemCount }
		or nil

	local v4 = v3 or v2.look
	local v5 = useLocalization({
		shop = "Feature.Avatar.Action.Shop",
		itemCount = {
			"Feature.Catalog.Label.TotalItemsParenthesis",
			itemCount = v4 == nil and 0 or v4.itemCount
		}
	})
	local lookId

	if v4 == nil then
		lookId = nil
	else
		lookId = v4.lookId
	end

	local v6 = {
		LayoutOrder = p.LayoutOrder,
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
	local hasLookError = FFlagMomentsHideUnavailableAvatarActionBar

	if hasLookError then
		if data.kind == "avatar" and v3 == nil then
			hasLookError = v2.status == "Unavailable"
		else
			hasLookError = false
		end
	end

	v6.hasLookError = hasLookError

	v6.isLoading = v3 == nil and v2.status ~= "Ready"
	local thumbnailImage

	if FFlagMomentsAvatarActionBarOutfitThumbnail and outfitId ~= nil then
		thumbnailImage = getOutfitThumbnail(outfitId) -- inferred equivalent call
	elseif lookId ~= nil then
		thumbnailImage = getLookThumbnail(lookId) -- inferred equivalent call
	end

	v6.thumbnailImage = thumbnailImage
	local priceText

	if not (v4 == nil or v4.totalPrice == nil) then
		priceText = Localization.NumberLocalization.localize(v4.totalPrice, LocalizationService.RobloxLocaleId)
	end

	v6.priceText = priceText

	v6.itemCountText = v5.itemCount
	v6.shopText = v5.shop
	v6.showShopButton = openAvatarLookTryOn ~= nil
	v6.isShopDisabled = isShopDisabled
	function v6.onShop()
		if openAvatarLookTryOn ~= nil and lookId ~= nil then
			if FFlagMomentsAvatarRecommendationActions then
				local function logAvatarAction(p2, p3)
					local feedItemId = data.feedItemId

					if v == nil or feedItemId == nil or feedItemId == "" then
						return
					end

					local success, result = pcall(function()
						v.logAction(
							p2,
							{
								itemId = feedItemId,
								tracingId = data.feedSessionId,
								contentType = data.contentType
							},
							p3
						)
					end)

					if not success then
						warn("Failed to log avatar recommendation action event", result)
					end
				end

				local feedItemId

				if FFlagAXEnableUnifiedLoggingAvatarMoment then
					feedItemId = data.feedItemId
				end

				local feedSessionId

				if FFlagAXEnableUnifiedLoggingAvatarMoment then
					feedSessionId = data.feedSessionId
				end

				local outfitId2

				if FFlagAXEnableUnifiedLoggingAvatarMoment then
					outfitId2 = outfitId
				end

				openAvatarLookTryOn(lookId, {
					feedItemId = feedItemId,
					feedSessionId = feedSessionId,
					outfitId = outfitId2,
					startDurationTimer = createAppActiveDurationTimer,
					onAvatarOutfitTryOn = function(avatarOutfitTryOnDurationSeconds: number)
						logAvatarAction(SignalActionType.AvatarOutfitTryOn, {
							avatarOutfitTryOnDurationSeconds = avatarOutfitTryOnDurationSeconds
						})
					end,
					onAvatarOutfitBuyScreenOpen = function(avatarOutfitBuyScreenOpenDurationSeconds: number)
						logAvatarAction(SignalActionType.AvatarOutfitBuyScreenOpen, {
							avatarOutfitBuyScreenOpenDurationSeconds = avatarOutfitBuyScreenOpenDurationSeconds
						})
					end,
					onPurchase = function(robuxSpent: number?)
						logAvatarAction(
							SignalActionType.Purchase,
							robuxSpent == nil and {} or { robuxSpent = robuxSpent }
						)
					end
				})
			elseif FFlagAXEnableUnifiedLoggingAvatarMoment then
				openAvatarLookTryOn(lookId, {
					feedItemId = data.feedItemId,
					feedSessionId = data.feedSessionId,
					outfitId = outfitId
				})
			else
				openAvatarLookTryOn(lookId)
			end
		end
	end

	return v6
end

return useAvatarActionBarViewModel
