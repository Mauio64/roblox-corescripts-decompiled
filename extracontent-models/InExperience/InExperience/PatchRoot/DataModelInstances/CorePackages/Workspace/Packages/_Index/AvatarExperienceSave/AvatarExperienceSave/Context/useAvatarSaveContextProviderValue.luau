local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")

local parent = AvatarExperienceSave.Parent

local React = require(parent.React)
local AvatarExperienceCommon = require(parent.AvatarExperienceCommon)
local Dash = require(parent.Dash)
local Cryo = require(parent.Cryo)
local Signals = require(parent.Signals)
local ToastRodux = require(parent.ToastRodux)
local tutils = require(parent.tutils)
local Navigation = require(parent.Navigation)
local RoactNavigation = require(parent.RoactNavigation)
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local NavigationRodux = require(parent.NavigationRodux)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local Promise = require(parent.Promise)
local LuauPolyfill = require(parent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

local useHydrateEquippedAvatarOutfitId = AvatarExperienceCommon.Hooks.useHydrateEquippedAvatarOutfitId
local useSelectorSignal = AvatarExperienceCommon.Hooks.useSelectorSignal
local useSignal = AvatarExperienceCommon.Hooks.useSignal
local useComputedSignal = AvatarExperienceCommon.Hooks.useComputedSignal
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactUtils2 = require(parent.RoactUtils)
local useStore = RoactUtils2.Hooks.RoactRodux.useStore
local useNavigation = Navigation.useNavigation

require(script.Parent.AvatarSaveContext)
local SaveStatusEnum = require(AvatarExperienceSave.Enums.SaveStatusEnum)
local ToastType = ToastRodux.Enums.ToastType
local Actions = RoactNavigation.Actions
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local AppPage = RobloxAppEnums.AppPage
local CustomGetStateForAction = AvatarExperienceNavigation.Enums.CustomGetStateForAction

local saveAvatar = require(AvatarExperienceSave.Requests.saveAvatar)
local saveProfileConfiguration = require(AvatarExperienceSave.Requests.saveProfileConfiguration)

local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage

local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local RegisterCustomGetStateForAction = AvatarExperienceNavigation.Actions.RegisterCustomGetStateForAction

local shouldInsertNewHistoryEntry = require(AvatarExperienceSave.Utils.shouldInsertNewHistoryEntry)
local shouldReplaceLastHistoryEntry = require(AvatarExperienceSave.Utils.shouldReplaceLastHistoryEntry)
local getSaveDict = require(AvatarExperienceSave.Utils.getSaveDict)
local checkHasChangesToSave = require(AvatarExperienceSave.Utils.checkHasChangesToSave)
local getInvalidAssetIdsToAssetTypeIdMap = require(AvatarExperienceSave.Utils.getInvalidAssetIdsToAssetTypeIdMap)
local removeInvalidAssetsFromCharacterData = require(AvatarExperienceSave.Utils.removeInvalidAssetsFromCharacterData)
local checkCharacterDataHasTryOnItems = require(AvatarExperienceSave.Utils.checkCharacterDataHasTryOnItems)
local selectCharacterData = require(AvatarExperienceSave.Selectors.selectCharacterData)
local selectHasAvatarData = require(AvatarExperienceSave.Selectors.selectHasAvatarData)
local NavigateToRoute = NavigationRodux.Thunks.NavigateToRoute
local SharedFlags = require(parent.SharedFlags)
local FFlagSplitPaneAvatarInitialSnapshot = SharedFlags.FFlagSplitPaneAvatarInitialSnapshot
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local buildHumanoidDescription = AvatarExperienceCommon.Utils.buildHumanoidDescription
local getGearAssetIdFromEquippedAssets = AvatarExperienceCommon.Utils.getGearAssetIdFromEquippedAssets

local getAssetIdToAssetTypeIdFromHumanoidDescription = AvatarExperienceCommon.Utils.getAssetIdToAssetTypeIdFromHumanoidDescription

local defineFastInt = game:DefineFastInt("FIntAXMinSaveIntervalSeconds", 2)
local defineFastInt2 = game:DefineFastInt("AXMaxUndoRedoHistory", 20)
local FFlagAXEnableManualSavingBlockingPrompt = AvatarExperienceFlags.FFlagAXEnableManualSavingBlockingPrompt
local FFlagAXBackgroundsPersistence = AvatarExperienceFlags.FFlagAXBackgroundsPersistence
local FFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local FFlagAXMomentsLookTryOnDelayAutoSave = AvatarExperienceFlags.FFlagAXMomentsLookTryOnDelayAutoSave

local v = {
	toastMessage = "Feature.Avatar.Message.SaveThrottled",
	isLocalized = false,
	toastType = ToastType.InformationMessage
}

local v2 = {
	toastMessage = "Feature.Avatar.Message.SaveSuccessWithInvalidAssets",
	isLocalized = false,
	toastType = ToastType.SuccessConfirmation
}

local v3 = {
	toastMessage = "Feature.Avatar.Message.SaveSuccess",
	isLocalized = false,
	toastType = ToastType.SuccessConfirmation
}

local v4 = {
	toastMessage = "Feature.Avatar.Message.SaveFailure",
	isLocalized = false,
	toastType = ToastType.InformationMessage
}

local v5 = { Home = AppPage.Home, More = AppPage.More, Chat = AppPage.Chat, Games = AppPage.Games }

local function buildHumanoidDescriptionForCharacterData(p) -- 1 equivalent call inferred from this helper
	return buildHumanoidDescription({
		currentAssets = p.equipped.EquippedAssets,
		avatarScales = p.equipped.AvatarScales,
		bodyColor3s = p.equipped.BodyColor3s,
		emotesSlotInfo = p.equipped.EquippedEmotes.slotInfo
	})
end

local function useAvatarSaveContextProviderValue()
	if FFlagSplitPaneAvatarInitialSnapshot then
		useHydrateEquippedAvatarOutfitId()
	end

	local v6 = useDispatch()
	local v7 = useNavigation()

	local v8 = useSelectorSignal(selectCharacterData, tutils.deepEqual)
	local v9 = useSelectorSignal(selectHasAvatarData)

	local getHistorySignal, v10 = useSignal({})
	local getCurrentHistoryIndexSignal, v11 = useSignal(0)

	local getLastSuccessfullySavedStateSignal, v12 = useSignal(nil)

	local v13, v14 = useSignal(nil)
	local v15, v16 = useSignal(0)
	local v17, v18 = useSignal(false)
	local v19, v20

	if FFlagAXMomentsLookTryOnDelayAutoSave then
		v19, v20 = useSignal(nil)
	else
		v19 = nil
		v20 = nil
	end

	local v21, v22, v23

	if FFlagSplitPaneAvatarInitialSnapshot then
		local v24 = useStore()
		local appearanceSnapshotStore = AvatarExperienceCommon.Stores.getAppearanceSnapshotStore(false)
		v21 = AvatarExperienceCommon.Stores.getEquippedAvatarOutfitIdStore(false)
		local getLastEquippedAvatarOutfitId = v21.getLastEquippedAvatarOutfitId

		React.useEffect(function()
			return Signals.createEffect(function(p)
				local lastEquippedAvatarOutfitId = getLastEquippedAvatarOutfitId(p)
				local v25 = getHistorySignal(false)
				local v26 = getCurrentHistoryIndexSignal(false)
				local v27 = v25[v26]

				if lastEquippedAvatarOutfitId ~= nil and v27 and v27.lastEquippedOutfitId == nil then
					local v28 = selectCharacterData(v24:getState())

					if tutils.deepEqual(v27.equipped, v28.equipped) then
						local clone = table.clone(v25)
						local clone2 = table.clone(v27)
						clone2.lastEquippedOutfitId = lastEquippedAvatarOutfitId
						clone[v26] = clone2
						v10(clone)
					end
				end
			end)
		end, {
			getLastEquippedAvatarOutfitId,
			getHistorySignal,
			getCurrentHistoryIndexSignal,
			v24,
			v10
		})

		v22 = React.useCallback(function(): boolean
			local lastEquippedAvatarOutfitId = getLastEquippedAvatarOutfitId(false)
			local state = v24:getState()

			if lastEquippedAvatarOutfitId == nil or not state.AvatarExperience.AvatarEditor.HasAvatarData then
				return false
			end

			local v25 = selectCharacterData(state)
			appearanceSnapshotStore.captureSnapshot({
				equipped = v25.equipped,
				tryOn = {
					TryOn = {},
					OutfitTryOn = { TryOnItems = {} },
					LastSavedTriedOnOutfit = {}
				},
				lastEquippedOutfitId = lastEquippedAvatarOutfitId
			})

			return true
		end, { getLastEquippedAvatarOutfitId, v24, appearanceSnapshotStore })

		v23 = React.useCallback(function(): boolean
			local snapshot = appearanceSnapshotStore.getSnapshot(false)

			if snapshot == nil then
				return false
			end

			local copy = tutils.deepCopy(snapshot)
			v21.setLastEquippedAvatarOutfitId(copy.lastEquippedOutfitId)
			v24:dispatch(CharacterHistoryStateChangeButtonActivated(copy))
			return true
		end, { appearanceSnapshotStore, v21, v24 })
	else
		v21 = nil
		v22 = nil
		v23 = nil
	end

	React.useEffect(function()
		return Signals.createEffect(function(p)
			local v24 = v9(p)
			local v25 = v8(p)
			local v26 = getHistorySignal(false)

			local v27 = v25.equipped.BodyPartRangeIds and tutils.fieldCount(v25.equipped.BodyPartRangeIds) > 0

			if v24 and v27 and #v26 == 0 then
				v10({ v25 })
				v11(1)

				v12(v25)
				v14(nil)
				v16(0)
			end
		end)
	end, {})

	React.useEffect(function()
		return Signals.createEffect(function(p)
			local v24 = v8(p)
			local v25 = getHistorySignal(false)
			local v26 = getCurrentHistoryIndexSignal(false)
			local v27 = v25[v26] or v24

			if shouldInsertNewHistoryEntry(v27, v24) and #v25 > 0 then
				local slice = Dash.slice(v25, 1, v26)
				table.insert(slice, v24)
				local v28 = v26 + 1

				if defineFastInt2 < #slice then
					table.remove(slice, 1)
					v28 -= 1
				end

				v10(slice)
				v11(v28)
			elseif shouldReplaceLastHistoryEntry(v27, v24) and #v25 > 0 then
				local slice = Dash.slice(v25)
				slice[v26] = v24
				v10(slice)
				v11(v26)
			end
		end)
	end, {})

	local useCallback = React.useCallback
	local function fn(p: number)
		local v24 = getHistorySignal(false)

		if p < 1 or #v24 < p then
			return nil
		end

		if FFlagSplitPaneAvatarInitialSnapshot then
			local lastEquippedOutfitId = v24[p].lastEquippedOutfitId
			v21.setLastEquippedAvatarOutfitId(lastEquippedOutfitId or "")
		end

		v11(p)
		return v24[p]
	end

	local v24

	if FFlagSplitPaneAvatarInitialSnapshot then
		v24 = v21
	end

	local updateHistoryIndexAndGetCharacterData = useCallback(fn, { getHistorySignal, v11, v24 })

	local v25 = React.useCallback(function(p)
		local v25 = getHistorySignal(false)
		local v26 = getCurrentHistoryIndexSignal(false)
		local v27 = v25[v26]

		if not v27 then
			return nil
		end

		local v28, v29 = removeInvalidAssetsFromCharacterData(v27, p)

		if not v29 then
			return nil
		end

		v25[v26] = v28
		v10(v25)
		return v28
	end, { getHistorySignal, v10, v11 })

	local timeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore()

	local getSaveEligibilityStatusSignal = useComputedSignal(function(p)
		if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(p) then
			return SaveStatusEnum.TimedOut
		end

		local v26 = getHistorySignal(p)
		local v27 = getCurrentHistoryIndexSignal(p)
		local v28 = getLastSuccessfullySavedStateSignal(p)
		local v29 = v13(p)
		local v30 = v26[v27]

		if not (v30 and v28) then
			return SaveStatusEnum.NoData
		end

		if v29 then
			return SaveStatusEnum.Saving
		end

		if v28 and not checkHasChangesToSave(v30, v28) then
			return SaveStatusEnum.AlreadySaved
		end

		if checkCharacterDataHasTryOnItems(v30) then
			return SaveStatusEnum.HasTryOns
		end

		return SaveStatusEnum.Eligible
	end)

	local v26 = React.useCallback(function(p, p2, p3, _, p4)
		local v26 = SaveStatusEnum.Success
		local v27

		if p4.Assets then
			local invalidAssetIdsToAssetTypeIdMap = getInvalidAssetIdsToAssetTypeIdMap(
				getAssetIdToAssetTypeIdFromHumanoidDescription(p),
				getAssetIdToAssetTypeIdFromHumanoidDescription(p2)
			)

			v27 = v25(invalidAssetIdsToAssetTypeIdMap)

			p3 = removeInvalidAssetsFromCharacterData(p3, invalidAssetIdsToAssetTypeIdMap)
		end

		v12(p3)
		v14(nil)

		if v27 ~= nil then
			v26 = SaveStatusEnum.SuccessWithInvalidAssets
		end

		if v26 == SaveStatusEnum.Success then
			v6(SetCurrentToastMessage(v3))
		elseif v26 == SaveStatusEnum.SuccessWithInvalidAssets then
			v6(SetCurrentToastMessage(v2))
		end

		if v27 then
			v6(CharacterHistoryStateChangeButtonActivated(v27))
		end

		return v26
	end, { getHistorySignal, getCurrentHistoryIndexSignal, v12, v14, v25 })

	local v27 = React.useCallback(function(p)
		v14(nil)

		if p == SaveStatusEnum.Throttled then
			v6(SetCurrentToastMessage(v))
		else
			v6(SetCurrentToastMessage(v4))
		end
	end, { v14, v6 })

	local trySaveAvatar = React.useCallback(function()
		return Promise.new(function(callback, callback2)
			if timeoutStatusStore and timeoutStatusStore.getIsTimedOut(false) then
				if
					FFlagAXTimeoutAcknowledgementGating
					and timeoutStatusStore.getStatus(false).requiresAcknowledgement
				then
					AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction()
				else
					v27(SaveStatusEnum.TimedOut)
				end
			else
				local v28 = getHistorySignal(false)
				local v29 = getCurrentHistoryIndexSignal(false)
				local v30 = getLastSuccessfullySavedStateSignal(false)
				local v31 = v28[v29]

				if v31 and v30 then
					local v32 = v15(false)

					if v32 > 0 and os.time() - v32 < defineFastInt then
						v27(SaveStatusEnum.Throttled)
						return
					end

					v14(v31)
					v16(os.time())
					local humanoidDescriptionForCharacterData = buildHumanoidDescriptionForCharacterData(v31) -- inferred equivalent call
					local v40 = Enum.HumanoidRigType[v31.equipped.AvatarType]
					local saveDict = getSaveDict(v31, v30)
					local backgroundAssetId

					if FFlagAXBackgroundsPersistence then
						backgroundAssetId = v31.equipped.BackgroundAssetId
					end

					local v41

					if saveDict.Background == true then
						v41 = backgroundAssetId ~= nil
					else
						v41 = false
					end

					local v42 = AvatarExperienceFlags.FFlagAXProfileConfigurationMultiFieldApply
						and { BackgroundAssetId = backgroundAssetId }
						or backgroundAssetId

					local v43 = false

					if FFlagAXBackgroundsPersistence then
						saveDict = Cryo.Dictionary.join(saveDict, { Background = Cryo.None })

						for _, save in saveDict do
							if save then
								v43 = true
								break
							end
						end
					end

					if v41 and not v43 then
						saveProfileConfiguration(v42):andThen(function()
							v18(false)
							v26(
								humanoidDescriptionForCharacterData,
								humanoidDescriptionForCharacterData,
								v31,
								v30,
								saveDict
							)

							callback()
						end):catch(function()
							v18(false)
							v27(SaveStatusEnum.Failure)
							callback2()
						end)
						return
					end

					local v44

					if v41 then
						v44 = saveProfileConfiguration(v42)
					else
						v44 = nil
					end

					saveAvatar(
						humanoidDescriptionForCharacterData,
						v40,
						saveDict,
						(getGearAssetIdFromEquippedAssets(v31.equipped.EquippedAssets))
					):andThen(function(p)
						v18(false)

						local function finishSuccess(p2) -- 3 equivalent calls inferred from this helper
							v26(
								humanoidDescriptionForCharacterData,
								p.humanoidDescriptionWithValidAssets,
								p2,
								v30,
								saveDict
							)

							callback()
						end

						if v44 then
							v44:andThen(function()
								finishSuccess(v31) -- inferred equivalent call
							end, function()
								local join = Cryo.Dictionary.join
								local join2 = Cryo.Dictionary.join
								local equipped = v31.equipped
								local backgroundAssetId2

								if v30.equipped.BackgroundAssetId == nil then
									backgroundAssetId2 = Cryo.None
								else
									backgroundAssetId2 = v30.equipped.BackgroundAssetId
								end

								finishSuccess(join(v31, { -- inferred equivalent call
									equipped = join2(equipped, {
										BackgroundAssetId = backgroundAssetId2
									})
								}))
							end)
							return
						end

						finishSuccess(v31) -- inferred equivalent call
					end):catch(function(_)
						v18(false)

						if timeoutStatusStore then
							timeoutStatusStore.fetchStatus()
						end

						v27(SaveStatusEnum.Failure)
						callback2()
					end)
				end
			end
		end)
	end, {
		timeoutStatusStore,
		getHistorySignal,
		getCurrentHistoryIndexSignal,
		v12,
		v14,
		v16,
		v25,
		v27,
		v18
	})

	if FFlagAXEnableManualSavingBlockingPrompt then
		local v28 = React.useCallback(function(name: string)
			return function()
				trySaveAvatar():finally(function()
					if FFlagSignalsNavP3Dispatch then
						navigationCommands.to(navigationCommands.fromLegacyPage({
							name = name,
							skipSaveBlockingPrompt = true
						}))
					else
						v6(NavigateToRoute({
							{ name = name, skipSaveBlockingPrompt = true }
						}))
					end
				end)
			end
		end, { trySaveAvatar, v6 })

		local useCallback2 = React.useCallback
		local function fn2(name: string)
			return function()
				task.spawn(function()
					local v29 = getLastSuccessfullySavedStateSignal(false)

					if FFlagSplitPaneAvatarInitialSnapshot and v29 ~= nil then
						v21.setLastEquippedAvatarOutfitId(v29.lastEquippedOutfitId or "")
					end

					v6(CharacterHistoryStateChangeButtonActivated(v29))

					task.wait()

					if FFlagSignalsNavP3Dispatch then
						navigationCommands.to(navigationCommands.fromLegacyPage({
							name = name,
							skipSaveBlockingPrompt = true
						}))
					else
						v6(NavigateToRoute({
							{ name = name, skipSaveBlockingPrompt = true }
						}))
					end
				end)
			end
		end

		local v29

		if FFlagSplitPaneAvatarInitialSnapshot then
			v29 = v21
		end

		local v30 = useCallback2(fn2, { v6, getLastSuccessfullySavedStateSignal, v29 })

		local v31 = React.useCallback(function(options, p)
			local routeName = (options or {}).routeName
			local params = (options or {}).params

			if
				options.type == Actions.Back
				and not options.immediate
				and p.routes[#p.routes]
				and p.routes[#p.routes].routeName == AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
			then
				return true, nil
			end

			if
				options.type ~= Actions.Navigate
				or v5[routeName] == nil
				or params ~= nil and tutils.fieldCount(params) ~= 0
				or getSaveEligibilityStatusSignal(false) ~= SaveStatusEnum.Eligible
			then
				return false, nil
			end

			if
				p.routes[#p.routes]
				and p.routes[#p.routes].routeName == AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt
			then
				return true, nil
			end

			local joined = Cryo.List.join(p.routes, {
				{
					key = AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
					routeName = AvatarScreen.SaveAvatarOnLeaveAvatarExperiencePrompt,
					params = {
						saveAndContinue = v28(routeName),
						continueWithoutSave = v30(routeName)
					}
				}
			})

			return true, Cryo.Dictionary.join(p, {
				routes = joined,
				index = #joined
			})
		end, { getSaveEligibilityStatusSignal, v28, v30 })

		React.useEffect(function()
			v7.dispatch(RegisterCustomGetStateForAction(
				CustomGetStateForAction.HandlerId.BlockAXExitOnUnsavedChanges,
				v31
			))
		end, { v7, v31 })
	end

	local v28, v29

	if FFlagAXMomentsLookTryOnDelayAutoSave then
		local ref = React.useRef(nil)

		local v30 = React.useCallback(function(p: number?)
			if ref.current ~= nil then
				clearTimeout(ref.current)
				ref.current = nil
			end

			if p == nil then
				return
			end

			ref.current = setTimeout(function()
				ref.current = nil
				local v30 = getSaveEligibilityStatusSignal(false)

				if v30 == SaveStatusEnum.Eligible or v30 == SaveStatusEnum.HasTryOns then
					trySaveAvatar()
				end
			end, p)
		end, { trySaveAvatar, getSaveEligibilityStatusSignal })

		React.useEffect(function()
			return function()
				v30(nil)
			end
		end, {})
		v28 = v30
		v29 = ref
	else
		v29 = nil
		v28 = nil
	end

	React.useEffect(function()
		return Signals.createEffect(function(p)
			local v30 = getHistorySignal(p)

			if v30[#v30] and v17(false) then
				local v31 = getSaveEligibilityStatusSignal(false)

				if v31 == SaveStatusEnum.Eligible or v31 == SaveStatusEnum.HasTryOns then
					if FFlagAXMomentsLookTryOnDelayAutoSave and v29 and v28 and v19 and v19(false) ~= nil then
						if v29.current == nil then
							v28(v19(false))
						end
					else
						trySaveAvatar()
					end
				end
			end
		end)
	end, {})

	local useCallback2 = React.useCallback
	local function fn2(p: number?)
		if FFlagAXMomentsLookTryOnDelayAutoSave and v20 then
			v20(p)

			if v29 and v29.current ~= nil and v28 then
				v28(p)
			end
		end

		v18(true)
	end

	local v30

	if FFlagAXMomentsLookTryOnDelayAutoSave then
		v30 = v20
	end

	local v31

	if FFlagAXMomentsLookTryOnDelayAutoSave then
		v31 = v28
	end

	local autoSaveNextNewSaveData = useCallback2(fn2, { v18, v30, v31 })

	local useMemo = React.useMemo
	local function fn3()
		local captureAppearanceSnapshot

		if FFlagSplitPaneAvatarInitialSnapshot then
			captureAppearanceSnapshot = v22
		end

		local restoreAppearanceSnapshot

		if FFlagSplitPaneAvatarInitialSnapshot then
			restoreAppearanceSnapshot = v23
		end

		return {
			captureAppearanceSnapshot = captureAppearanceSnapshot,
			restoreAppearanceSnapshot = restoreAppearanceSnapshot,
			getHistorySignal = getHistorySignal,
			getCurrentHistoryIndexSignal = getCurrentHistoryIndexSignal,
			updateHistoryIndexAndGetCharacterData = updateHistoryIndexAndGetCharacterData,
			getLastSuccessfullySavedStateSignal = getLastSuccessfullySavedStateSignal,
			getSaveEligibilityStatusSignal = getSaveEligibilityStatusSignal,
			trySaveAvatar = trySaveAvatar,
			autoSaveNextNewSaveData = autoSaveNextNewSaveData
		}
	end

	local v32

	if FFlagSplitPaneAvatarInitialSnapshot then
		v32 = v22
	end

	local v43

	if FFlagSplitPaneAvatarInitialSnapshot then
		v43 = v23
	end

	return useMemo(fn3, {
		getHistorySignal,
		getCurrentHistoryIndexSignal,
		updateHistoryIndexAndGetCharacterData,
		getLastSuccessfullySavedStateSignal,
		getSaveEligibilityStatusSignal,
		trySaveAvatar,
		autoSaveNextNewSaveData,
		v32,
		v43
	})
end

return useAvatarSaveContextProviderValue
