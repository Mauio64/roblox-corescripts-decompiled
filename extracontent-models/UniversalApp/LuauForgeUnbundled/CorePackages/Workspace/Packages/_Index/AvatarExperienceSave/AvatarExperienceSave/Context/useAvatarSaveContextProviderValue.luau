local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/React")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/AvatarExperienceCommon")
local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/Dash")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/Cryo")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/Signals")
local ToastRodux = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/ToastRodux")
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/tutils")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/Navigation")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/RoactNavigation")
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/AvatarExperienceNavigation")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/AvatarExperienceFlags")
local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/NavigationRodux")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/RobloxAppEnums")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/Promise")
local LuauPolyfill = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/LuauPolyfill")
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

local useHydrateEquippedAvatarOutfitId = AvatarExperienceCommon.Hooks.useHydrateEquippedAvatarOutfitId
local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local useSignal = AvatarExperienceCommon.Hooks.useSignal
local useComputedSignal = AvatarExperienceCommon.Hooks.useComputedSignal
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/RoactUtils").Hooks.RoactRodux.useDispatch
local useStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/RoactUtils").Hooks.RoactRodux.useStore
local useNavigation = Navigation.useNavigation

require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Context/AvatarSaveContext")
local SaveStatusEnum = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Enums/SaveStatusEnum")
local toastType = ToastRodux.Enums.ToastType
local actions = RoactNavigation.Actions
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local appPage = RobloxAppEnums.AppPage
local customGetStateForAction = AvatarExperienceNavigation.Enums.CustomGetStateForAction

local saveAvatar = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Requests/saveAvatar")
local saveProfileConfiguration = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Requests/saveProfileConfiguration")

local setCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage

local characterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local registerCustomGetStateForAction = AvatarExperienceNavigation.Actions.RegisterCustomGetStateForAction

local shouldInsertNewHistoryEntry = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/shouldInsertNewHistoryEntry")
local shouldReplaceLastHistoryEntry = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/shouldReplaceLastHistoryEntry")
local getSaveDict = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/getSaveDict")
local checkHasChangesToSave = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/checkHasChangesToSave")
local getInvalidAssetIdsToAssetTypeIdMap = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/getInvalidAssetIdsToAssetTypeIdMap")
local removeInvalidAssetsFromCharacterData = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/removeInvalidAssetsFromCharacterData")
local checkCharacterDataHasTryOnItems = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Utils/checkCharacterDataHasTryOnItems")
local selectCharacterData = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Selectors/selectCharacterData")
local selectHasAvatarData = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSave/AvatarExperienceSave/Selectors/selectHasAvatarData")
local navigateToRoute = NavigationRodux.Thunks.NavigateToRoute
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/SharedFlags")
local fFlagSplitPaneAvatarInitialSnapshot = SharedFlags.FFlagSplitPaneAvatarInitialSnapshot
local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSave/RobloxAppNavigation").NavigationCommands else nil

local buildHumanoidDescription = AvatarExperienceCommon.Utils.buildHumanoidDescription
local getGearAssetIdFromEquippedAssets = AvatarExperienceCommon.Utils.getGearAssetIdFromEquippedAssets

local getAssetIdToAssetTypeIdFromHumanoidDescription = AvatarExperienceCommon.Utils.getAssetIdToAssetTypeIdFromHumanoidDescription

local defineFastInt = game:DefineFastInt("FIntAXMinSaveIntervalSeconds", 2)
local defineFastInt2 = game:DefineFastInt("AXMaxUndoRedoHistory", 20)
local fFlagAXEnableManualSavingBlockingPrompt = AvatarExperienceFlags.FFlagAXEnableManualSavingBlockingPrompt
local fFlagAXBackgroundsPersistence = AvatarExperienceFlags.FFlagAXBackgroundsPersistence
local fFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local fFlagAXMomentsLookTryOnDelayAutoSave = AvatarExperienceFlags.FFlagAXMomentsLookTryOnDelayAutoSave

local v5 = {
	toastMessage = "Feature.Avatar.Message.SaveThrottled",
	isLocalized = false,
	toastType = toastType.InformationMessage
}

local v6 = {
	toastMessage = "Feature.Avatar.Message.SaveSuccessWithInvalidAssets",
	isLocalized = false,
	toastType = toastType.SuccessConfirmation
}

local v7 = {
	toastMessage = "Feature.Avatar.Message.SaveSuccess",
	isLocalized = false,
	toastType = toastType.SuccessConfirmation
}

local v8 = {
	toastMessage = "Feature.Avatar.Message.SaveFailure",
	isLocalized = false,
	toastType = toastType.InformationMessage
}

local v9 = {
	Home = appPage.Home,
	More = appPage.More,
	Chat = appPage.Chat,
	Games = appPage.Games
}

local function buildHumanoidDescriptionForCharacterData(p2)
	return buildHumanoidDescription({
		currentAssets = p2.equipped.EquippedAssets,
		avatarScales = p2.equipped.AvatarScales,
		bodyColor3s = p2.equipped.BodyColor3s,
		emotesSlotInfo = p2.equipped.EquippedEmotes.slotInfo
	})
end

local function useAvatarSaveContextProviderValue()
	if fFlagSplitPaneAvatarInitialSnapshot then
		useHydrateEquippedAvatarOutfitId()
	end

	local v10 = useDispatch()
	local v11 = useNavigation()

	local v12 = useSelectorSignal(selectCharacterData, tutils.deepEqual)
	local v13 = useSelectorSignal(selectHasAvatarData)

	local v14, v15 = useSignal({})
	local v16, v17 = useSignal(0)

	local v18, v19 = useSignal(nil)

	local v20, v21 = useSignal(nil)
	local v22, v23 = useSignal(0)
	local v24, v25 = useSignal(false)
	local v26, v27

	if fFlagAXMomentsLookTryOnDelayAutoSave then
		v26, v27 = useSignal(nil)
	else
		v26 = nil
		v27 = nil
	end

	local v28, v29, v30

	if fFlagSplitPaneAvatarInitialSnapshot then
		local v31 = useStore()
		local appearanceSnapshotStore = AvatarExperienceCommon.Stores.getAppearanceSnapshotStore(false)
		v28 = AvatarExperienceCommon.Stores.getEquippedAvatarOutfitIdStore(false)
		local getLastEquippedAvatarOutfitId = v28.getLastEquippedAvatarOutfitId

		React.useEffect(function()
			return Signals.createEffect(function(p2)
				local lastEquippedAvatarOutfitId = getLastEquippedAvatarOutfitId(p2)
				local v32 = v14(false)
				local v33 = v16(false)
				local v34 = v32[v33]

				if lastEquippedAvatarOutfitId ~= nil and v34 and v34.lastEquippedOutfitId == nil then
					local v35 = selectCharacterData(v31:getState())

					if tutils.deepEqual(v34.equipped, v35.equipped) then
						local clone = table.clone(v32)
						local clone2 = table.clone(v34)
						clone2.lastEquippedOutfitId = lastEquippedAvatarOutfitId
						clone[v33] = clone2
						v15(clone)
					end
				end
			end)
		end, { getLastEquippedAvatarOutfitId, v14, v16, v31, v15 })

		v29 = React.useCallback(function(): boolean
			local lastEquippedAvatarOutfitId = getLastEquippedAvatarOutfitId(false)
			local state = v31:getState()

			if
				lastEquippedAvatarOutfitId == nil
				or not state.AvatarExperience.AvatarEditor.HasAvatarData
			then
				return false
			end

			local v32 = selectCharacterData(state)
			appearanceSnapshotStore.captureSnapshot({
				equipped = v32.equipped,
				tryOn = {
					TryOn = {},
					OutfitTryOn = { TryOnItems = {} },
					LastSavedTriedOnOutfit = {}
				},
				lastEquippedOutfitId = lastEquippedAvatarOutfitId
			})

			return true
		end, { getLastEquippedAvatarOutfitId, v31, appearanceSnapshotStore })

		v30 = React.useCallback(function(): boolean
			local snapshot = appearanceSnapshotStore.getSnapshot(false)

			if snapshot == nil then
				return false
			end

			local copy = tutils.deepCopy(snapshot)
			v28.setLastEquippedAvatarOutfitId(copy.lastEquippedOutfitId)
			v31:dispatch(characterHistoryStateChangeButtonActivated(copy))
			return true
		end, { appearanceSnapshotStore, v28, v31 })
	else
		v28 = nil
		v29 = nil
		v30 = nil
	end

	React.useEffect(function()
		return Signals.createEffect(function(p2)
			local v31 = v13(p2)
			local v32 = v12(p2)
			local v33 = v14(false)

			local v34 = v32.equipped.BodyPartRangeIds
				and tutils.fieldCount(v32.equipped.BodyPartRangeIds) > 0

			if v31 and v34 and #v33 == 0 then
				v15({ v32 })
				v17(1)

				v19(v32)
				v21(nil)
				v23(0)
			end
		end)
	end, {})

	React.useEffect(function()
		return Signals.createEffect(function(p2)
			local v31 = v12(p2)
			local v32 = v14(false)
			local v33 = v16(false)
			local v34 = v32[v33] or v31

			if shouldInsertNewHistoryEntry(v34, v31) and #v32 > 0 then
				local slice = Dash.slice(v32, 1, v33)
				table.insert(slice, v31)
				local v35 = v33 + 1

				if defineFastInt2 < #slice then
					table.remove(slice, 1)
					v35 -= 1
				end

				v15(slice)
				v17(v35)
			elseif shouldReplaceLastHistoryEntry(v34, v31) and #v32 > 0 then
				local slice = Dash.slice(v32)
				slice[v33] = v31
				v15(slice)
				v17(v33)
			end
		end)
	end, {})

	local useCallback = React.useCallback
	local function fn(p2)
		local v31 = v14(false)

		if p2 < 1 or #v31 < p2 then
			return nil
		end

		if fFlagSplitPaneAvatarInitialSnapshot then
			local lastEquippedOutfitId = v31[p2].lastEquippedOutfitId
			v28.setLastEquippedAvatarOutfitId(lastEquippedOutfitId or "")
		end

		v17(p2)
		return v31[p2]
	end

	local v33 = useCallback(fn, { v14, v17, if fFlagSplitPaneAvatarInitialSnapshot then v28 else nil })

	local v34 = React.useCallback(function(p2)
		local v35 = v14(false)
		local v36 = v16(false)
		local v37 = v35[v36]

		if not v37 then
			return nil
		end

		local v38, v39 = removeInvalidAssetsFromCharacterData(v37, p2)

		if not v39 then
			return nil
		end

		v35[v36] = v38
		v15(v35)
		return v38
	end, { v14, v15, v17 })

	local timeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore()

	local v35 = useComputedSignal(function(p2)
		if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(p2) then
			return SaveStatusEnum.TimedOut
		end

		local v36 = v14(p2)
		local v37 = v16(p2)
		local v38 = v18(p2)
		local v39 = v20(p2)
		local v40 = v36[v37]

		if not (v40 and v38) then
			return SaveStatusEnum.NoData
		end

		if v39 then
			return SaveStatusEnum.Saving
		end

		if v38 and not checkHasChangesToSave(v40, v38) then
			return SaveStatusEnum.AlreadySaved
		end

		if checkCharacterDataHasTryOnItems(v40) then
			return SaveStatusEnum.HasTryOns
		end

		return SaveStatusEnum.Eligible
	end)

	local v36 = React.useCallback(function(p2, p3, p4, p5, p6)
		local v37 = SaveStatusEnum.Success
		local v38

		if p6.Assets then
			local v39 = getInvalidAssetIdsToAssetTypeIdMap(
				getAssetIdToAssetTypeIdFromHumanoidDescription(p2),
				getAssetIdToAssetTypeIdFromHumanoidDescription(p3)
			)

			v38 = v34(v39)

			p4 = removeInvalidAssetsFromCharacterData(p4, v39)
		end

		v19(p4)
		v21(nil)

		if v38 ~= nil then
			v37 = SaveStatusEnum.SuccessWithInvalidAssets
		end

		if v37 == SaveStatusEnum.Success then
			v10(setCurrentToastMessage(v7))
		elseif v37 == SaveStatusEnum.SuccessWithInvalidAssets then
			v10(setCurrentToastMessage(v6))
		end

		if v38 then
			v10(characterHistoryStateChangeButtonActivated(v38))
		end

		return v37
	end, { v14, v16, v19, v21, v34 })

	local v37 = React.useCallback(function(p2)
		v21(nil)

		if p2 == SaveStatusEnum.Throttled then
			v10(setCurrentToastMessage(v5))
		else
			v10(setCurrentToastMessage(v8))
		end
	end, { v21, v10 })

	local v38 = React.useCallback(function()
		return Promise.new(function(callback, callback2)
			if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(false) then
				if
					fFlagAXTimeoutAcknowledgementGating
					and timeoutStatusStore.getStatus(false).requiresAcknowledgement
				then
					AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction()
				else
					v37(SaveStatusEnum.TimedOut)
				end
			else
				local v39 = v14(false)
				local v40 = v16(false)
				local v41 = v18(false)
				local v42 = v39[v40]

				if v42 and v41 then
					local v43 = v22(false)

					if v43 > 0 and os.time() - v43 < defineFastInt then
						v37(SaveStatusEnum.Throttled)
						return
					end

					v21(v42)
					v23(os.time())
					local humanoidDescription = buildHumanoidDescription({
						currentAssets = v42.equipped.EquippedAssets,
						avatarScales = v42.equipped.AvatarScales,
						bodyColor3s = v42.equipped.BodyColor3s,
						emotesSlotInfo = v42.equipped.EquippedEmotes.slotInfo
					})

					local v44 = Enum.HumanoidRigType[v42.equipped.AvatarType]
					local joined = getSaveDict(v42, v41)

					local backgroundAssetId = if fFlagAXBackgroundsPersistence then v42.equipped.BackgroundAssetId else nil

					local v45 = joined.Background == true and backgroundAssetId ~= nil
					local v46 = AvatarExperienceFlags.FFlagAXProfileConfigurationMultiFieldApply
						and { BackgroundAssetId = backgroundAssetId }
						or backgroundAssetId

					local v47 = false

					if fFlagAXBackgroundsPersistence then
						joined = Cryo.Dictionary.join(joined, {
							Background = Cryo.None
						})

						for k, v49 in joined do
							if v49 then
								v47 = true
								break
							end
						end
					end

					if v45 and not v47 then
						saveProfileConfiguration(v46):andThen(function()
							v25(false)
							v36(humanoidDescription, humanoidDescription, v42, v41, joined)

							callback()
						end):catch(function()
							v25(false)
							v37(SaveStatusEnum.Failure)
							callback2()
						end)
						return
					end

					local v48 = if v45 then saveProfileConfiguration(v46) else nil

					saveAvatar(
						humanoidDescription,
						v44,
						joined,
						(getGearAssetIdFromEquippedAssets(v42.equipped.EquippedAssets))
					):andThen(function(p2)
						v25(false)

						local function finishSuccess(p3)
							v36(humanoidDescription, p2.humanoidDescriptionWithValidAssets, p3, v41, joined)

							callback()
						end

						if v48 then
							v48:andThen(function()
								v36(
									humanoidDescription,
									p2.humanoidDescriptionWithValidAssets,
									v42,
									v41,
									joined
								)

								callback()
							end, function()
								local join = Cryo.Dictionary.join
								local join2 = Cryo.Dictionary.join
								local equipped = v42.equipped
								local v52 = if v41.equipped.BackgroundAssetId == nil then Cryo.None else v41.equipped.BackgroundAssetId
								local v53 = join(v42, {
									equipped = join2(equipped, {
										BackgroundAssetId = v52
									})
								})
								v36(
									humanoidDescription,
									p2.humanoidDescriptionWithValidAssets,
									v53,
									v41,
									joined
								)

								callback()
							end)
							return
						end

						v36(humanoidDescription, p2.humanoidDescriptionWithValidAssets, v42, v41, joined)

						callback()
					end):catch(function(p2)
						v25(false)

						if timeoutStatusStore then
							timeoutStatusStore.fetchStatus()
						end

						v37(SaveStatusEnum.Failure)
						callback2()
					end)
				end
			end
		end)
	end, {
		timeoutStatusStore,
		v14,
		v16,
		v19,
		v21,
		v23,
		v34,
		v37,
		v25
	})

	if fFlagAXEnableManualSavingBlockingPrompt then
		local v39 = React.useCallback(function(p2)
			return function()
				v38():finally(function()
					if fFlagSignalsNavP3Dispatch then
						navigationCommands.to(navigationCommands.fromLegacyPage({
							name = p2,
							skipSaveBlockingPrompt = true
						}))
					else
						v10(navigateToRoute({
							{ name = p2, skipSaveBlockingPrompt = true }
						}))
					end
				end)
			end
		end, { v38, v10 })

		local useCallback2 = React.useCallback
		local function fn2(p2)
			return function()
				task.spawn(function()
					local v40 = v18(false)

					if fFlagSplitPaneAvatarInitialSnapshot and v40 ~= nil then
						v28.setLastEquippedAvatarOutfitId(v40.lastEquippedOutfitId or "")
					end

					v10(characterHistoryStateChangeButtonActivated(v40))

					task.wait()

					if fFlagSignalsNavP3Dispatch then
						navigationCommands.to(navigationCommands.fromLegacyPage({
							name = p2,
							skipSaveBlockingPrompt = true
						}))
					else
						v10(navigateToRoute({
							{ name = p2, skipSaveBlockingPrompt = true }
						}))
					end
				end)
			end
		end

		local v42 = useCallback2(fn2, {
			v10,
			v18,
			if fFlagSplitPaneAvatarInitialSnapshot then v28 else nil
		})

		local v43 = React.useCallback(function(options, p2)
			local routeName = (options or {}).routeName
			local params = (options or {}).params

			if
				options.type == actions.Back
				and not options.immediate
				and p2.routes[#p2.routes]
				and p2.routes[#p2.routes].routeName == avatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
			then
				return true, nil
			end

			if
				options.type ~= actions.Navigate
				or v9[routeName] == nil
				or params ~= nil and tutils.fieldCount(params) ~= 0
				or v35(false) ~= SaveStatusEnum.Eligible
			then
				return false, nil
			end

			if
				p2.routes[#p2.routes]
				and p2.routes[#p2.routes].routeName == avatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
			then
				return true, nil
			end

			local joined = Cryo.List.join(p2.routes, {
				{
					key = avatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
					routeName = avatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
					params = {
						saveAndContinue = v39(routeName),
						continueWithoutSave = v42(routeName)
					}
				}
			})

			return true, Cryo.Dictionary.join(p2, {
				routes = joined,
				index = #joined
			})
		end, { v35, v39, v42 })

		React.useEffect(function()
			v11.dispatch(registerCustomGetStateForAction(
				customGetStateForAction.HandlerId.BlockAXExitOnUnsavedChanges,
				v43
			))
		end, { v11, v43 })
	end

	local v39, v40

	if fFlagAXMomentsLookTryOnDelayAutoSave then
		local ref = React.useRef(nil)

		local v41 = React.useCallback(function(p2)
			if ref.current ~= nil then
				clearTimeout(ref.current)
				ref.current = nil
			end

			if p2 == nil then
				return
			end

			ref.current = setTimeout(function()
				ref.current = nil
				local v42 = v35(false)

				if v42 == SaveStatusEnum.Eligible or v42 == SaveStatusEnum.HasTryOns then
					v38()
				end
			end, p2)
		end, { v38, v35 })

		React.useEffect(function()
			return function()
				v41(nil)
			end
		end, {})
		v39 = v41
		v40 = ref
	else
		v40 = nil
		v39 = nil
	end

	React.useEffect(function()
		return Signals.createEffect(function(p2)
			local v41 = v14(p2)

			if v41[#v41] and v24(false) then
				local v42 = v35(false)

				if v42 == SaveStatusEnum.Eligible or v42 == SaveStatusEnum.HasTryOns then
					if
						fFlagAXMomentsLookTryOnDelayAutoSave
						and v40
						and v39
						and v26
						and v26(false) ~= nil
					then
						if v40.current == nil then
							v39(v26(false))
						end
					else
						v38()
					end
				end
			end
		end)
	end, {})

	local useCallback2 = React.useCallback
	local function fn2(p2)
		if fFlagAXMomentsLookTryOnDelayAutoSave and v27 then
			v27(p2)

			if v40 and v40.current ~= nil and v39 then
				v39(p2)
			end
		end

		v25(true)
	end

	local v42 = if fFlagAXMomentsLookTryOnDelayAutoSave then v27 else nil
	local v44 = useCallback2(fn2, { v25, v42, if fFlagAXMomentsLookTryOnDelayAutoSave then v39 else nil })

	local useMemo = React.useMemo
	local function fn3()
		return {
			captureAppearanceSnapshot = if fFlagSplitPaneAvatarInitialSnapshot then v29 else nil,
			restoreAppearanceSnapshot = if fFlagSplitPaneAvatarInitialSnapshot then v30 else nil,
			getHistorySignal = v14,
			getCurrentHistoryIndexSignal = v16,
			updateHistoryIndexAndGetCharacterData = v33,
			getLastSuccessfullySavedStateSignal = v18,
			getSaveEligibilityStatusSignal = v35,
			trySaveAvatar = v38,
			autoSaveNextNewSaveData = v44
		}
	end

	local v46 = if fFlagSplitPaneAvatarInitialSnapshot then v29 else nil
	return useMemo(fn3, {
		v14,
		v16,
		v33,
		v18,
		v35,
		v38,
		v44,
		v46,
		if fFlagSplitPaneAvatarInitialSnapshot then v30 else nil
	})
end

return useAvatarSaveContextProviderValue
