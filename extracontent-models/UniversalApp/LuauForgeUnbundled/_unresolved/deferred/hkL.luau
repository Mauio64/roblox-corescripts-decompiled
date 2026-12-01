local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local module3 = require("@luauforge/deferred/gXV")

local catalogItemCard = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCard
local itemCardThumbnail = module3.ItemCardComponents.ItemCardThumbnail

require("@luauforge/bundled/dWI")

local module4 = require("@luauforge/deferred/hkM")
require("@luauforge/deferred/hkQ")
local fFlagAXTestSkeletonInCatalog = AvatarExperienceFlags.FFlagAXTestSkeletonInCatalog
local module5 = require("@luauforge/deferred/hkP")

local v5 = if module5 then require("@luauforge/deferred/hkR") else nil

return (React.forwardRef(function(props, p2)
	local v6 = useTokens()

	local useMemo = React.useMemo
	local function fn()
		local v7

		if props.thumbnailUrl then
			v7 = React.createElement(itemCardThumbnail, {
				ref = props.thumbnailRef,
				tag = props.thumbnailTag,
				url = props.thumbnailUrl,
				onLoaded = props.onThumbnailLoaded,
				imageRect = props.thumbnailRect,
				inSkeletonExperiment = fFlagAXTestSkeletonInCatalog
			})
		end

		if module5 and v5 and v7 and props.isAutoplayAllowed then
			return React.createElement(
				v5,
				{
					preview = props.autoplayPreview,
					isSelected = props.isSelected,
					animationPack = props.animationAutoplayPack,
					pageGroup = props.autoplayPageGroup
				},
				v7
			)
		end

		return v7
	end

	local thumbnailRef = props.thumbnailRef
	local thumbnailTag = props.thumbnailTag
	local inputBindings = props.inputBindings
	local thumbnailUrl = props.thumbnailUrl
	local onThumbnailLoaded = props.onThumbnailLoaded
	local thumbnailRect = props.thumbnailRect
	local medium = v6.Radius.Medium
	local autoplayPreview = props.autoplayPreview
	local isSelected = if props.autoplayPreview then props.isSelected else nil
	local animationAutoplayPack = props.animationAutoplayPack
	local autoplayPageGroup = props.autoplayPageGroup
	local v8 = if module5 then props.isAutoplayAllowed else nil
	local v9 = useMemo(fn, {
		thumbnailRef,
		thumbnailTag,
		inputBindings,
		thumbnailUrl,
		onThumbnailLoaded,
		thumbnailRect,
		medium,
		autoplayPreview,
		isSelected,
		animationAutoplayPack,
		autoplayPageGroup,
		v8
	})

	local createElement = React.createElement
	local fragment = React.Fragment
	local v12 = if props.animationTabsItemData then React.createElement(module4, {
		bundleInfo = props.animationTabsItemData,
		ZIndex = 2,
		paddingTop = UDim.new(0, v6.Gap.XSmall)
	}) else nil
	return createElement(fragment, nil, {
		AnimationTabs = v12,
		Tile = React.createElement(catalogItemCard, {
			ref = p2,
			onActivated = props.onActivated,
			onOverlayButtonActivated = props.onOverlayButtonActivated,
			overlayButtonText = props.overlayButtonText,
			presentationSlot = v9,
			priceLineContent = props.priceLineContent,
			creator = props.creator,
			title = props.title,
			itemType = props.itemType,
			itemInfo = props.itemInfo,
			itemStatus = props.itemStatus,
			itemLicensingInfo = props.itemLicensingInfo,
			headerAspectRatio = props.headerAspectRatio,
			headerSize = props.headerSize,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			isSelected = props.isSelected,
			backgroundLayers = props.backgroundLayers,
			imageScaleType = props.imageScaleType
		})
	})
end))
