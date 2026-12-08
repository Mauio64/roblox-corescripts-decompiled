local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useInputType = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.useInputType
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module = require("@luauforge/bundled/eho")
local tutils = require(CorePackages.Packages.tutils)

local module2 = require("@luauforge/bundled/dJH")
local module3 = require("@luauforge/bundled/ehk")
local module4 = require("@luauforge/bundled/hhK")

local module5 = require("@luauforge/bundled/fRP")

local module6 = require("@luauforge/bundled/fSB")
local logOnOverlayClosed = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Debug.logOnOverlayClosed
local navigateWithLock = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Thunks.NavigateWithLock
local module7 = require("@luauforge/bundled/hhM")
local module8 = require("@luauforge/bundled/hba")
local sendAXCounterV2 = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").sendAXCounterV2
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local module11 = require("@luauforge/bundled/hhN")
local getFaeFeatureAccessStore = AvatarExperienceCatalog.Stores.GetFaeFeatureAccessStore
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local itemStatus = AvatarExperienceCommon.Enums.ItemStatus
require("@luauforge/bundled/egP")
require("@luauforge/bundled/eaM")

local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local itemData = AvatarExperienceCommon.State.Selectors.ItemData

local module13 = require("@luauforge/bundled/hhO")

local module14 = require("@luauforge/bundled/fSj")
local module15 = require("@luauforge/bundled/fSC")
local module16 = require("@luauforge/bundled/fRS")
local module17 = require("@luauforge/bundled/hhR")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane

local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/fRe") else nil

local defineFastFlag = game:DefineFastFlag("AXFixItemDetailsMoreButtonHighlighted", false)
local defineFastFlag2 = game:DefineFastFlag("AXNoTimedOptionsForOwnedItems", false)
local fFlagAXShowFaeUpsell = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXShowFaeUpsell
local fFlagAXDurablesForMIS = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXDurablesForMIS
local fFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local fFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting
local fFlagAppIaHomeShowCampaignTab = SharedFlags.FFlagAppIaHomeShowCampaignTab
local fFlagAXItemDetailsSduiDockedTitleCoversFade = AvatarExperienceFlags.FFlagAXItemDetailsSduiDockedTitleCoversFade

local avatarItemGiftEntryPoint = module11.Components.AvatarItemGiftEntryPoint

local function selectIsItemFAE(p2, p3, p4): boolean
	local v6 = itemData(p2.AvatarExperience.Common, p3, p4)

	if v6 and v6.itemStatus then
		return table.find(v6.itemStatus, itemStatus.IsFAE) ~= nil
	end

	return false
end

local function selectCollectibleItemId(p2, p3, p4)
	local v6 = itemData(p2.AvatarExperience.Common, p3, p4)

	if v6 then
		return v6.collectibleItemId
	end

	return nil
end

local function selectBuyActionBarFaeFeatureAccess(p2, p3, p4, p5)
	local v6 = itemData(p2.AvatarExperience.Common, p3, p4)
	local v7 = if v6 and v6.itemStatus then table.find(v6.itemStatus, itemStatus.IsFAE) ~= nil else false

	return {
		showFaeUpsell = p5.showFaeUpsell and v7 or false,
		canClaimFaeItem = p5.canClaimFaeItem and v7 or false
	}
end

local function BuyActionBar(props)
	module15()

	local v6 = if fFlagAXShowFaeUpsell then getFaeFeatureAccessStore.useFaeFeatureAccess() else nil

	local state, setState = React.useState(false)
	local v7 = useNavigation()
	local v8 = useInputType()
	local v9 = useDispatch()

	local v10 = React.useCallback(function()
		if defineFastFlag then
			setState(false)
		else
			setState(true)
		end

		logOnOverlayClosed("BuyActionBar", v8 == module2.InputType.Gamepad)
	end, { v8 })

	local v11 = React.useCallback(function()
		local param = v7.getParam("fromProfile")
		local v12 = v7.state.routeName == avatarScreen.TryOnItem
		local v13

		if fFlagEnableSplitPane and param and not v12 and v5.isSupportPaneLayoutActive() then
			v13 = false
		else
			v13 = param or v12
		end

		v9(navigateWithLock(function()
			v7.navigate(avatarScreen.CatalogContextMenu, {
				itemId = props.itemId,
				itemType = props.itemType,
				onOverlayClosed = v10,
				centered = v13,
				hideItemDetailsButtonVisible = v12,
				itemDetailsPeekViewRefs = props.itemDetailsPeekViewRefs
			})
		end))
		setState(true)
	end, { v9, props.itemDetailsPeekViewRefs, v10, props.itemType, props.itemId, v7 })
	local v12

	if module7.isEnabled() and module.readTestVariable(module7.ShowShareButtonOnActionBar) then
		local v13 = React.useCallback(function()
			sendAXCounterV2(module3.Counter.ShareButtonProfileration.ShareButtonClicked, {
				itemId = props.itemId,
				itemType = props.itemType
			})
		end, { props.itemId, props.itemType })

		v12 = module8(props.itemId, props.itemType, false, v13)
	end

	local v13

	if fFlagAXShowFaeUpsell then
		v13 = useSelector(function(p2)
			local itemId = props.itemId
			local itemType = props.itemType
			local v14 = v6
			local v15 = itemData(p2.AvatarExperience.Common, itemId, itemType)
			local v16

			if v15 and v15.itemStatus then
				v16 = table.find(v15.itemStatus, itemStatus.IsFAE) ~= nil
			else
				v16 = false
			end

			return {
				showFaeUpsell = v14.showFaeUpsell and v16 or false,
				canClaimFaeItem = v14.canClaimFaeItem and v16 or false
			}
		end, tutils.shallowEqual)
	end

	local itemId = props.itemId
	local itemType = props.itemType
	local selectedTimedOptionDays = props.selectedTimedOptionDays
	local hidePrice = props.hidePrice
	local showTimedOptionInBuyButton = props.showTimedOptionInBuyButton
	local v15 = if fFlagAXShowFaeUpsell then v13 else nil
	local v16 = module16(
		v10,
		itemId,
		itemType,
		selectedTimedOptionDays,
		hidePrice,
		showTimedOptionInBuyButton,
		v15
	)
	local v17

	if fFlagAXDurables2Option then
		v17 = module16(v10, props.itemId, props.itemType, 3, false, true)
	end

	local v18 = if fFlagAXShowFaeUpsell then module17(v6.showFaeUpsell, v6.canClaimFaeItem) else nil

	local v19 = React.useCallback(function(p2)
		local v20 = itemData(p2.AvatarExperience.Common, props.itemId, props.itemType)
		return v20 and v20.isOwned and not v20.expirationTime or false
	end, { props.itemId, props.itemType })

	local v20 = if defineFastFlag2 or fFlagAXShowFaeUpsell then useSelector(v19) else nil
	local v21

	if fFlagAXGifting then
		v21 = React.useCallback(function(p2)
			local itemId2 = props.itemId
			local itemType2 = props.itemType
			local v22 = itemData(p2.AvatarExperience.Common, itemId2, itemType2)

			if v22 then
				return v22.collectibleItemId
			end

			return nil
		end, { props.itemId, props.itemType })
	end

	local v22 = if fFlagAXGifting then useSelector(v21) else nil
	local v23

	if fFlagAXGifting then
		v23 = React.useMemo(function()
			return React.createElement(avatarItemGiftEntryPoint, {
				collectibleItemId = v22,
				LayoutOrder = 1
			})
		end, { v22 })
	end

	local v24 = fFlagAXShowFaeUpsell

	if v24 then
		if v18 then
			if v13 then
				v24 = if v13.showFaeUpsell then not v20 else v13.canClaimFaeItem and not v20
			else
				v24 = v13
			end
		else
			v24 = v18
		end
	end

	local v26 = (if defineFastFlag2 then props.timedOptions and not v20 else props.timedOptions)
		and (not fFlagAXDurables2Option or v16.buttonActionType == module14.PurchaseFromRoblox or v16.buttonActionType == module14.Loading)

	if fFlagAXItemDetailsSduiDockedTitleCoversFade then
		local v27 = not (v24 or v26)
			and not props.hideGradient
			and v16.buttonActionType ~= module14.CustomizeLink
		local onActionBarFadeShownChanged = props.onActionBarFadeShownChanged
		React.useEffect(function()
			if onActionBarFadeShownChanged then
				onActionBarFadeShownChanged(v27)
			end
		end, { v27, onActionBarFadeShownChanged })
	end

	if v24 and v18 then
		return React.createElement(module13, {
			titleText = v18,
			actionButtonText = v16.buttonText,
			onActionActivated = v16.onActivated,
			onMoreActivated = v11,
			isActionDisabled = v16.buttonIsDisabled,
			isActionLoading = v16.buttonIsLoading
		})
	end

	if v26 then
		local createElement = React.createElement
		local v27 = if fFlagAXDurables2Option then module6 else module5
		local v28 = {
			timedOptions = props.timedOptions,
			itemId = 0,
			itemType = 0,
			buttonProps = 0,
			rentalButtonProps = 0,
			onMoreButtonActivated = 0,
			onSelectedDaysChanged = 0,
			selectedTimedOptionIndexInReducer = 0
		}
		local v29 = if fFlagAXDurablesForMIS then props.itemId else nil
		v28.itemId = v29
		local v30 = if fFlagAXDurablesForMIS then props.itemType else nil
		v28.itemType = v30
		v28.buttonProps = v16

		if not fFlagAXDurables2Option then
			v17 = nil
		end

		v28.rentalButtonProps = v17

		if not fFlagAXDurables2Option then
			v11 = nil
		end

		v28.onMoreButtonActivated = v11
		v28.onSelectedDaysChanged = props.setSelectedTimedOptionDays

		local v31 = if fFlagAXDurablesForMIS then props.selectedTimedOptionIndexInReducer else nil
		v28.selectedTimedOptionIndexInReducer = v31
		return createElement(v27, v28)
	else
		local createElement = React.createElement
		local v28 = {
			ZIndex = props.ZIndex,
			leftPadding = props.leftPadding,
			rightPadding = props.rightPadding,
			topPadding = props.topPadding,
			bottomPadding = props.bottomPadding or 0,
			showMoreButton = props.showMoreButton or true,
			showMiddleButton = v12 and true or nil,
			onMiddleButtonActivated = 0,
			middleButtonIcon = 0,
			buttonProps = 0,
			onMoreButtonActivated = 0,
			isMoreButtonSelected = 0,
			hideGradient = 0,
			showSecondaryButton = 0,
			secondaryButtonText = 0,
			onSecondaryButtonActivated = 0,
			giftButton = 0,
			shouldShowNewPlusBanner = 0,
			newPlusBannerLocalizations = 0,
			onNewPlusBannerHeightChanged = 0
		}

		local v29 = if v12 then v12.onActivated else nil
		v28.onMiddleButtonActivated = v29
		local v30 = if v12 then v12.icon else nil
		v28.middleButtonIcon = v30
		v28.buttonProps = v16
		v28.onMoreButtonActivated = v11
		v28.isMoreButtonSelected = state
		v28.hideGradient = props.hideGradient
		local v31 = if fFlagAXDurablesForMIS then props.showSecondaryButton else nil
		v28.showSecondaryButton = v31
		local v32 = if fFlagAXDurablesForMIS then props.secondaryButtonText else nil
		v28.secondaryButtonText = v32
		local v33 = if fFlagAXDurablesForMIS then props.onSecondaryButtonActivated else nil
		v28.onSecondaryButtonActivated = v33

		if not fFlagAXGifting then
			v23 = nil
		end

		v28.giftButton = v23
		local v34 = if fFlagAppIaHomeShowCampaignTab then props.shouldShowNewPlusBanner else nil
		v28.shouldShowNewPlusBanner = v34
		local v35 = if fFlagAppIaHomeShowCampaignTab then props.newPlusBannerLocalizations else nil
		v28.newPlusBannerLocalizations = v35

		local v36 = if fFlagAppIaHomeShowCampaignTab then props.onNewPlusBannerHeightChanged else nil
		v28.onNewPlusBannerHeightChanged = v36
		return createElement(module4, v28)
	end
end

return React.memo(BuyActionBar)
