local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)

local Constants = require(ProfilePlatform.Common.Constants)
local RoactUtils = require(parent.RoactUtils)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useMarketplaceAnalyticsContext = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
require(ProfilePlatform.Common.AssetInfo)
local NetworkingCatalog = require(ProfilePlatform.Networking.NetworkingCatalog)
local SharedFlags = require(parent.SharedFlags)
local FFlagProfilePlatformEnableInventory = SharedFlags.FFlagProfilePlatformEnableInventory
local SharedFlags2 = require(parent.SharedFlags)
local FFlagProfilePlatformEnableStore = SharedFlags2.FFlagProfilePlatformEnableStore

local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local SharedFlags3 = require(parent.SharedFlags)
local FFlagAddIEMProfilePage = SharedFlags3.FFlagAddIEMProfilePage
local SharedFlags4 = require(parent.SharedFlags)
local FFlagAXEnableProfileTab = SharedFlags4.FFlagAXEnableProfileTab
local FFlagProfileInspectAvatarCWEntry = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarCWEntry)
local GetInspectAvatarTooltipStore = require(ProfilePlatform.Stores.GetInspectAvatarTooltipStore)

local FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 = require(ProfilePlatform.Flags.FFlagSocialEnableProfileInspectAndBuyAnalyticsV2)
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId

local IXPService = game:GetService("IXPService")
local defineFastString = game:DefineFastString(
	"SocialProfileCurrentlyWearingClickThroughLayer",
	"Social.ProfileCurrentlyWearingClickThrough"
)

local AssetsCarousel = require(ProfilePlatform.Components.AssetsCarousel)

local function CurrentlyWearingCarousel(p)
	local v = useDispatch()
	local v2 = useProfileWrapperContext()
	local v3 = useProfileAnalyticsContext()
	local v4

	if FFlagProfilePlatformEnableInventory then
		v4 = useLocalization({ currentlyWearing = TextKeys.CurrentlyWearing })
	end

	local v5 = useMarketplaceAnalyticsContext()
	local source

	if FFlagAddIEMProfilePage then
		source = v2.sourceInfo.source
	else
		source = nil
	end

	local v6

	if FFlagProfileInspectAvatarCWEntry then
		v6 = useLocalUserId()
	end

	local v7

	if FFlagProfileInspectAvatarCWEntry then
		v7 = tostring(v2.profileId) == tostring(v6)
	end

	local v8 = FFlagProfileInspectAvatarCWEntry and not v7 and source ~= Enums.Sources.InExperienceProfile
	local v9

	if FFlagProfileInspectAvatarCWEntry then
		v9 = useNavigation()
	else
		v9 = nil
	end

	local onActivateHeader

	if FFlagProfileInspectAvatarCWEntry then
		local useCallback = React.useCallback
		local function fn()
			GetInspectAvatarTooltipStore(false).permanentlyDismiss()

			if FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
				v3.fireAnalyticsEvent(EventNames.CurrentlyWearingHeaderButton)
			end

			v9.navigate(Enums.Screens.InspectAvatarSheet)
		end

		local v10

		if FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
			v10 = v3
		end

		onActivateHeader = useCallback(fn, { v9, v10 })
	end

	local openItemDetails = React.useCallback(function(p2: string, p3: string, _: string?, _: string?, p4: number?)
		if FFlagAddIEMProfilePage and source == Enums.Sources.InExperienceProfile then
			v2.navigateTo.inspectAvatar()
			return
		end

		v2.navigateTo.itemOrBundleDetails(p2, p3)
		IXPService:LogFlagLinkedUserLayerExposure(defineFastString)

		if FFlagProfilePlatformEnableStore then
			local fireAnalyticsEvent = v3.fireAnalyticsEvent
			local catalogItemOpened = EventNames.CatalogItemOpened
			local v10

			if FFlagProfilePlatformUseCatalogItemOpenedNewFields then
				v10 = {
					btnContext = tostring(Enums.Components.CurrentlyWearing),
					btnUnitId = tostring(p2),
					btnSortPosition = tostring(p4)
				}
			else
				v10 = {
					source = tostring(Enums.Components.CurrentlyWearing),
					positionInComponent = tostring(p4),
					component = tostring(Enums.Components.CurrentlyWearing),
					itemId = tostring(p2)
				}
			end

			fireAnalyticsEvent(catalogItemOpened, v10)

			v2.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(
				v5,
				p2,
				p3,
				tostring(Enums.Components.CurrentlyWearing),
				p4
			)
		else
			v3.fireAnalyticsEvent(EventNames.CatalogItemOpened)
			v2.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(v5, p2, p3)
		end
	end, {
		v2.navigateTo.itemOrBundleDetails,
		v2.externalAnalytics.catalogAnalytics,
		v2.navigateTo.tryOnItem,
		v2.navigateTo.inspectAvatar,
		source
	})

	local assets = useProfileJsonComponent(Enums.Components.CurrentlyWearing).assets or {}

	local assets2 = useSelector((React.useCallback(function(p2)
		local bundleDetails = p2[Constants.RODUX_KEY].BundleDetails or {}
		local assetDetails = p2[Constants.RODUX_KEY].AssetDetails or {}
		local result = {}
		local v10 = 1

		for _, asset in assets do
			local v11

			if asset.itemType == Enums.ItemTypes.Bundle then
				v11 = bundleDetails[tostring(asset.assetId)]
			else
				v11 = assetDetails[tostring(asset.assetId)]
			end

			if not v11 then
				continue
			end

			v11.itemType = asset.itemType
			result[v10] = v11
			v10 += 1
		end

		return result
	end, { assets })))

	React.useEffect(function()
		if #assets > 0 then
			v(NetworkingCatalog.GetItemAndBundleDetails.API(assets))
		end
	end, { assets, v })

	if not (#assets2 > 0) then
		return nil
	end

	local createElement = React.createElement
	local title

	if FFlagProfilePlatformEnableInventory then
		title = v4.currentlyWearing
	end

	local v10 = {
		title = title,
		layoutOrder = p.layoutOrder,
		assets = assets2,
		openItemDetails = openItemDetails,
		onActivateHeader = 0,
		tileVariant = 0
	}

	if not v8 then
		onActivateHeader = nil
	end

	v10.onActivateHeader = onActivateHeader
	local tileVariant

	if FFlagAXEnableProfileTab then
		tileVariant = v2.currentlyWearingVariant
	end

	v10.tileVariant = tileVariant
	return (createElement(AssetsCarousel, v10))
end

return CurrentlyWearingCarousel
