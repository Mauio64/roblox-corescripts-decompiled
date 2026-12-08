local module = require("@luauforge/bundled/ivC")
local module2 = require("@luauforge/bundled/ivZ")
local module3 = require("@luauforge/bundled/iwa")
local module4 = require("@luauforge/bundled/iwb")
local module5 = require("@luauforge/bundled/ivH")
local useTokens = module5.Hooks.useTokens
local buttonVariant = module5.Enums.ButtonVariant
local module6 = require("@luauforge/bundled/ivG")
local usePreferredInput = module6.usePreferredInput
local module7 = require("@luauforge/bundled/ivN")
local useDispatch = module7.Hooks.RoactRodux.useDispatch
local useSelector = module7.Hooks.RoactRodux.useSelector
local useStore = module7.Hooks.RoactRodux.useStore
local useIsTvRemoteDevice = module7.Hooks.useIsTvRemoteDevice
local useSignalState = require("@luauforge/bundled/iwc").useSignalState
local useLocalization = require("@luauforge/bundled/iwd").Hooks.useLocalization
local module8 = require("@luauforge/bundled/iwe")
local performFetch = module8.PerformFetch
local retrievalStatus = module8.Enum.RetrievalStatus

local centralOverlayType = require("@luauforge/bundled/iwf").CentralOverlayType

local fFlagSplitPaneMicroGamepadPointerControls = require("@luauforge/bundled/ivW").FFlagSplitPaneMicroGamepadPointerControls

require("@luauforge/bundled/ivB")
local module9 = require("@luauforge/bundled/ivV")

local splitPaneStore = require("@luauforge/bundled/iwg").SplitPaneStore
local supportPaneMode = require("@luauforge/bundled/iwh").Enums.SupportPaneMode

local module10 = require("@luauforge/bundled/iwi")
local getUseSelectorDeepEquals = module10.Utils.getUseSelectorDeepEquals
local getEquippedAvatarOutfitIdStore = module10.Stores.getEquippedAvatarOutfitIdStore
local useHydrateEquippedAvatarOutfitId = module10.Hooks.useHydrateEquippedAvatarOutfitId

local avatarScreen = require("@luauforge/bundled/ivT").Enums.AvatarScreen

local supportRegionAvatarOverlayAnalytics = require("@luauforge/bundled/ivU").Surfaces.SupportRegionAvatarOverlayAnalytics
local fFlagSplitPaneAvatarMetrics = require("@luauforge/bundled/ivW").FFlagSplitPaneAvatarMetrics
local fFlagSplitPaneUnsavedDialogAlertStyle = require("@luauforge/bundled/ivW").FFlagSplitPaneUnsavedDialogAlertStyle

require("@luauforge/bundled/ivF")

local outfitTypes = module10.Enums.OutfitTypes
local categories = require("@luauforge/bundled/iwj").Enums.Categories
local module11 = require("@luauforge/bundled/ivK")
local module12 = require("@luauforge/bundled/iwk")
local module13 = require("@luauforge/bundled/iwl")

local v5 = nil
local avatarsCategoryIndex = nil
local flag = false

local function resolveEditorCategoryIndices(p2)
	if flag then
		return
	end

	for k, v6 in p2.getAvatarEditorCategories() do
		if v6.Id == categories.All then
			v5 = k
		elseif v6.Name == p2.CharacterKey then
			avatarsCategoryIndex = k
		end
	end

	flag = true
end

local function getEditAvatarCategoryIndex(p2)
	resolveEditorCategoryIndices(p2)

	if v5 ~= nil then
		return v5
	end

	if avatarsCategoryIndex ~= nil then
		return avatarsCategoryIndex
	end

	error("All and Avatars categories are missing from the avatar editor")
end

local function getAvatarsCategoryIndex(p2)
	resolveEditorCategoryIndices(p2)

	if avatarsCategoryIndex ~= nil then
		return avatarsCategoryIndex
	end

	error("Avatars category is missing from the avatar editor")
end

local function selectStatusBarHeight(p2)
	return p2.TopBar.statusBarHeight
end

local function selectEquippedAssets(p2)
	return p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
end

local function selectIsApplyingOutfit(p2)
	local avatarScene = p2.AvatarExperience.AvatarScene
	local isApplyingOutfit

	if avatarScene == nil or avatarScene.Character == nil then
		isApplyingOutfit = false
	else
		isApplyingOutfit = avatarScene.Character.WaitingOnLayeredClothingUpdates == true
	end

	return isApplyingOutfit
end

local function useSupportRegionAvatarOverlayProps()
	local v6 = module9()
	local v7 = useDispatch()
	local v8

	if module12 then
		v8 = nil
	else
		v8 = useStore()
		useHydrateEquippedAvatarOutfitId()
	end

	local v9 = module.useCallback(function(p2)
		local ownedItemIdsBySubtype = p2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype
		return ownedItemIdsBySubtype and ownedItemIdsBySubtype[v6.EditableCharacterKey] or {}
	end, { v6.EditableCharacterKey })
	local v10 = module.useCallback(function(p2): boolean
		local pageFinished = p2.AvatarExperience.AvatarEditor.PageFinished
		return pageFinished ~= nil and pageFinished[v6.EditableCharacterKey] == true
	end, { v6.EditableCharacterKey })

	module.useEffect(function()
		supportRegionAvatarOverlayAnalytics.logPageView()
	end, {})

	local v11 = useLocalization({
		unsavedChangesDialogTitle = "Feature.SplitPane.UnsavedChangesDialogTitle",
		unsavedChangesDialogBody = "Feature.SplitPane.UnsavedChangesDialogBody",
		unsavedChangesDialogPrimaryCTA = "Feature.SplitPane.UnsavedChangesDialogPrimaryCTA",
		unsavedChangesDialogSecondaryCTA = "Feature.SplitPane.UnsavedChangesDialogSecondaryCTA",
		editAvatarButtonText = "Feature.SplitPane.EditAvatarButtonText",
		noAdditionalAvatarsDialogTitle = "Feature.SplitPane.NoAdditionalAvatarsDialogTitle",
		noAdditionalAvatarsDialogBody = "Feature.SplitPane.NoAdditionalAvatarsDialogBody",
		noAdditionalAvatarsDialogPrimaryCTA = "Feature.SplitPane.NoAdditionalAvatarsDialogPrimaryCTA",
		nextAvatar = "Feature.SplitPane.Label.NextAvatar",
		previousAvatar = "Feature.SplitPane.Label.PreviousAvatar",
		rotate = "Feature.SplitPane.Label.Rotate"
	})

	local v12 = useTokens()
	local v13 = usePreferredInput()

	local v14 = if fFlagSplitPaneMicroGamepadPointerControls then useIsTvRemoteDevice() else false

	local v15 = v13 == module6.Input.Directional and not v14

	local v19 = module.useCallback(function(p2)
		splitPaneStore.getStore().setSupportPaneEntryTarget(p2)
	end, {})

	local v20 = v13 == module6.Input.Pointer
	local state, setState = module.useState(false)

	local v21 = module.useCallback(function()
		setState(true)
	end, {})

	local v22 = module.useCallback(function()
		setState(false)
	end, {})

	local v23, v24 = module4.useAnimatedBinding(module11.getEditAvatarTransparency(false, v20))

	module.useEffect(function()
		v24(module4.ease(module11.getEditAvatarTransparency(state, v20), {
			duration = v12.Time.Time_200,
			easingStyle = v12.Ease.StandardOut
		}))
	end, { state, v20, v12 })

	local v25 = module.useMemo(function()
		return v23:map(module11.isEditAvatarVisible)
	end, { v23 })

	local equippedAvatarOutfitIdStore = getEquippedAvatarOutfitIdStore(false)
	local v26 = useSignalState(equippedAvatarOutfitIdStore.getLastEquippedAvatarOutfitId)

	local v27 = useSelector(selectStatusBarHeight)
	local v28 = useSelector(v9, getUseSelectorDeepEquals())
	local v29 = useSelector(v10)
	local v31 = useSelector((module.useCallback(function(p2)
		return performFetch.GetStatus(p2, v6.OutfitsKey .. v6.EditableCharacterKey)
	end, { v6.OutfitsKey, v6.EditableCharacterKey })))

	local v32 = useSelector(selectIsApplyingOutfit)
	local state2, setState2 = module.useState(false)
	local ref = module.useRef(state2)
	ref.current = state2
	local ref2 = module.useRef(false)
	local state3, setState3, v33, v34

	if module12 then
		state3 = nil
		setState3 = nil
		v33 = nil
		v34 = nil
	else
		v33 = useSelector(selectEquippedAssets)

		state3, setState3 = module.useState(0)

		local v35 = v28[1]
		v34 = useSelector((module.useCallback(function(p2)
			if v35 == nil then
				return nil
			end

			return p2.AvatarExperience.AvatarEditor.OutfitInfos[tostring(v35)]
		end, { v35 })))
	end

	local v35 = not (v29 or #v28 >= 25)
	module.useEffect(function()
		if v35 then
			v7(v6.GetOutfits(
				v6.EditableCharacterKey,
				true,
				v6.EditableCharacterKey,
				outfitTypes.Avatar,
				nil
			))
		end
	end, { v7, v6, v35 })

	if not module12 then
		module.useEffect(function()
			if
				v26 == nil
				or v31 == retrievalStatus.Done and #v28 == 0
				or (v33 == nil or next(v33) == nil)
			then
				return
			end

			if #v28 == 0 then
				return
			end

			if v26 ~= "" then
				local v36 = module3.List.find(v28, v26)

				if v36 ~= nil then
					setState3(v36)
					return
				end
			end

			local v36 = v28[1]

			if v34 == nil then
				v7(v6.GetOutfit((tostring(v36))))
				return
			end

			if not v6.isWearingOutfit(v8:getState(), v34) then
				setState3(0)

				return
			end

			setState3(1)
			equippedAvatarOutfitIdStore.setLastEquippedAvatarOutfitId((tostring(v36)))
		end, {
			v26,
			v28,
			v33,
			v34,
			v8,
			v7,
			equippedAvatarOutfitIdStore,
			v31,
			v6
		})
	end

	local v36 = module.useCallback(function()
		local navigateIntoAvatarExperience = v6.NavigateIntoAvatarExperience
		local avatarEditor = avatarScreen.AvatarEditor
		resolveEditorCategoryIndices(v6)
		local v39

		if v5 == nil then
			if avatarsCategoryIndex == nil then
				error("All and Avatars categories are missing from the avatar editor")
			else
				v39 = avatarsCategoryIndex
			end
		else
			v39 = v5
		end

		v7(navigateIntoAvatarExperience(avatarEditor, { category = v39 }))
	end, { v7, v6 })

	local v37 = module.useCallback(function()
		local navigateIntoAvatarExperience = v6.NavigateIntoAvatarExperience
		local avatarEditor = avatarScreen.AvatarEditor
		resolveEditorCategoryIndices(v6)
		local v40

		if avatarsCategoryIndex == nil then
			error("Avatars category is missing from the avatar editor")
		else
			v40 = avatarsCategoryIndex
		end

		v7(navigateIntoAvatarExperience(avatarEditor, { category = v40 }))
	end, { v7, v6 })

	local v38 = module.useCallback(function()
		supportRegionAvatarOverlayAnalytics.logEditAvatarClick()
		v36()
	end, { v36 })

	local v39 = module.useCallback(function(callback)
		local setCentralOverlay = v6.SetCentralOverlay
		local confirmationDialog = centralOverlayType.ConfirmationDialog
		local v41 = {
			title = v11.unsavedChangesDialogTitle,
			body = v11.unsavedChangesDialogBody,
			confirmButtonText = v11.unsavedChangesDialogPrimaryCTA,
			cancelButtonText = v11.unsavedChangesDialogSecondaryCTA,
			cancelButtonVariant = 0,
			hasBackdrop = false,
			onConfirm = 0,
			onCancel = 0,
			onClose = 0
		}

		local v42 = if fFlagSplitPaneUnsavedDialogAlertStyle then buttonVariant.Alert else nil
		v41.cancelButtonVariant = v42

		function v41.onConfirm()
			supportRegionAvatarOverlayAnalytics.logUnsavedDialogClick("save")
			v7(v6.CloseCentralOverlay())
			v37()
		end
		function v41.onCancel()
			supportRegionAvatarOverlayAnalytics.logUnsavedDialogClick("switch_anyway")
			v7(v6.CloseCentralOverlay())
			callback()
		end
		function v41.onClose()
			supportRegionAvatarOverlayAnalytics.logUnsavedDialogClick("close")
			v7(v6.CloseCentralOverlay())
		end

		v7(setCentralOverlay(confirmationDialog, v41))

		if fFlagSplitPaneAvatarMetrics then
			supportRegionAvatarOverlayAnalytics.logDialogShown(supportRegionAvatarOverlayAnalytics.Dialog.UnsavedChanges)
		end
	end, {
		v7,
		v11.unsavedChangesDialogBody,
		v11.unsavedChangesDialogPrimaryCTA,
		v11.unsavedChangesDialogSecondaryCTA,
		v11.unsavedChangesDialogTitle,
		v37,
		v6
	})

	local v40 = module.useCallback(function()
		v7(v6.SetCentralOverlay(centralOverlayType.ConfirmationDialog, {
			title = v11.noAdditionalAvatarsDialogTitle,
			body = v11.noAdditionalAvatarsDialogBody,
			confirmButtonText = v11.noAdditionalAvatarsDialogPrimaryCTA,
			hasBackdrop = false,
			onConfirm = function()
				supportRegionAvatarOverlayAnalytics.logNoAdditionalAvatarsDialogClick("create_avatar")
				v7(v6.CloseCentralOverlay())
				v37()
			end,
			onCancel = function()
				supportRegionAvatarOverlayAnalytics.logNoAdditionalAvatarsDialogClick("cancel")
				v7(v6.CloseCentralOverlay())
			end
		}))

		if fFlagSplitPaneAvatarMetrics then
			supportRegionAvatarOverlayAnalytics.logDialogShown(supportRegionAvatarOverlayAnalytics.Dialog.NoAdditionalAvatars)
		end
	end, {
		v7,
		v11.noAdditionalAvatarsDialogBody,
		v11.noAdditionalAvatarsDialogPrimaryCTA,
		v11.noAdditionalAvatarsDialogTitle,
		v37,
		v6
	})
	local v41

	if module12 then
		v41 = nil
	else
		v41 = module.useCallback(function(p2, p3)
			if ref.current then
				return
			end

			local state4 = v8:getState()
			local outfitInfos = state4.AvatarExperience.AvatarEditor.OutfitInfos
			local outfitInfoAtIndex, v42 = module11.getOutfitInfoAtIndex(v28, outfitInfos, p2)
			supportRegionAvatarOverlayAnalytics.logChevronClick(p3, outfitInfoAtIndex ~= nil)

			if outfitInfoAtIndex == nil then
				if v42 ~= nil then
					v7(v6.GetOutfit(v42))
				end
			else
				local function performSwitch()
					ref.current = true
					setState2(true)

					v7(v6.EquipOutfit({ outfitInfo = outfitInfoAtIndex }))

					setState3(p2)
				end

				local outfitInfoAtIndex2, v43 = module11.getOutfitInfoAtIndex(v28, outfitInfos, state3)

				if outfitInfoAtIndex2 == nil and v43 ~= nil then
					v7(v6.GetOutfit(v43))
					return
				end

				if outfitInfoAtIndex2 == nil or not v6.isWearingOutfit(state4, outfitInfoAtIndex2) then
					v39(performSwitch)
					return
				end

				ref.current = true
				setState2(true)

				v7(v6.EquipOutfit({ outfitInfo = outfitInfoAtIndex }))

				setState3(p2)
			end
		end, { v28, state3, v8, v7, v39, v6 })
	end

	module.useEffect(function()
		if not state2 then
			ref2.current = false
		elseif v32 then
			ref2.current = true
		elseif ref2.current then
			setState2(false)
		end
	end, { state2, v32 })

	module.useEffect(function()
		if not state2 then
			return
		end

		local thread = task.delay(3, function()
			setState2(false)
		end)
		return function()
			task.cancel(thread)
		end
	end, { state2 })

	local v42 = module.useCallback(function()
		splitPaneStore.getStore().toggleSupportPaneMode(supportPaneMode.Collapsed)
	end, {})
	local v43

	if module12 then
		local v44 = module.useCallback(function(): boolean
			if ref.current then
				return false
			end

			ref.current = true
			setState2(true)
			return true
		end, {})

		v43 = module13(v6, v26, v29 or #v28 >= 25 or v31 == retrievalStatus.Done, ref, v44, v39, v40)
	end

	local v44 = if module12 then v43.shouldShowLeftChevron else module11.hasPreviousOutfit(state3, #v28)

	local v45 = module.useMemo(function()
		local v46 = {}

		table.insert(v46, { keyCode = Enum.KeyCode.ButtonR2, label = v11.nextAvatar })

		if v44 then
			table.insert(v46, {
				keyCode = Enum.KeyCode.ButtonL2,
				label = v11.previousAvatar
			})
		end

		table.insert(v46, { keyCode = Enum.KeyCode.Thumbstick2, label = v11.rotate })

		return v46
	end, { v44, v11.nextAvatar, v11.previousAvatar, v11.rotate })
	local v46, v47, v48, v49

	if module12 then
		v46 = nil
	else
		v47 = module11.hasNextOutfit(state3, #v28)

		v46 = (v29 or #v28 >= 25 or v31 == retrievalStatus.Done) and not v47

		v49 = module.useCallback(function()
			v41(state3 - 1, module2.Previous)
		end, { v41, state3 })

		v48 = module.useCallback(function()
			if v46 then
				v40()
			else
				v41(state3 + 1, module2.Next)
			end
		end, { v41, state3, v46, v40 })
	end

	local v51 = if module12 then v43.shouldShowLeftChevron else module11.shouldShowLeftChevron(state3)

	local v52 = if module12 then v43.shouldShowRightChevron else module11.shouldShowRightChevron(state3, 25)
	local v50 = {
		topInset = v27,
		showSwitchOutfitControls = not v15,
		showEditAvatar = not v15,
		showShortcutCluster = v15,
		showCollapseButton = not v15,
		showTopEditAvatar = v15,
		showLeftChevron = v51,
		showRightChevron = v52,
		onCollapseActivated = v42,
		onLeftChevronActivated = 0,
		onRightChevronActivated = 0,
		onEditAvatarActivated = 0,
		onOverlayMouseEnter = 0,
		onOverlayMouseLeave = 0,
		editAvatarTransparency = 0,
		isEditAvatarVisible = 0,
		editAvatarButtonText = 0,
		hasNextOutfit = 0,
		hasNoAdditionalAvatars = 0,
		isSwitchingOutfit = 0,
		shortcuts = 0,
		setEntryTarget = 0
	}

	if module12 then
		v49 = v43.onLeftChevronActivated
	end

	v50.onLeftChevronActivated = v49

	if module12 then
		v48 = v43.onRightChevronActivated
	end

	v50.onRightChevronActivated = v48

	v50.onEditAvatarActivated = v38
	v50.onOverlayMouseEnter = v21
	v50.onOverlayMouseLeave = v22
	v50.editAvatarTransparency = v23
	v50.isEditAvatarVisible = v25
	v50.editAvatarButtonText = v11.editAvatarButtonText

	if module12 then
		v47 = v43.hasNextOutfit
	end

	v50.hasNextOutfit = v47

	local v53 = if module12 then v43.hasNoAdditionalAvatars else v46
	v50.hasNoAdditionalAvatars = v53

	v50.isSwitchingOutfit = state2
	v50.shortcuts = v45
	v50.setEntryTarget = v19
	return v50
end

return useSupportRegionAvatarOverlayProps
