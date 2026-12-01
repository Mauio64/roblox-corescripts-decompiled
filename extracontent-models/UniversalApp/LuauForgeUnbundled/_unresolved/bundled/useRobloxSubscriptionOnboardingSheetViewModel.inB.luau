local module = require("@luauforge/bundled/inl")
local module2 = require("@luauforge/bundled/inn")
local module3 = require("@luauforge/bundled/inC")
local module4 = require("@luauforge/bundled/inD")
require("@luauforge/bundled/inE")
local module5 = require("@luauforge/bundled/inq")
local module6 = require("@luauforge/bundled/inF")
local module7 = require("@luauforge/bundled/inG")
local module8 = require("@luauforge/bundled/inr")

require("@luauforge/bundled/inv")
local module9 = require("@luauforge/bundled/inH")
local module10 = require("@luauforge/bundled/inK")
local module11 = require("@luauforge/bundled/inM")
local module12 = require("@luauforge/bundled/inN")
local module13 = require("@luauforge/bundled/inP")
local module14 = require("@luauforge/bundled/inp")
local module15 = require("@luauforge/bundled/inO")
local module16 = require("@luauforge/bundled/inQ")

local module17 = require("@luauforge/bundled/inR")

local fFlagRobloxSubscriptionOnboardingSnackbar = require("@luauforge/bundled/iny").FFlagRobloxSubscriptionOnboardingSnackbar

require("@luauforge/bundled/inx")

local getRbxThumb = module2.Utility.getRbxThumb
local iconName = module2.Enums.IconName
local thumbnailType = module2.Enums.ThumbnailType
local thumbnailSize = module2.Enums.ThumbnailSize
local useFocusRoot = module3.useFocusRoot
local focusNavigableSurfaceIdentifierEnum = module3.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = module3.FocusNavigationEventNameEnum
local useSignalState = module5.useSignalState
local useLocalUserId = module6.useLocalUserId
local useUserAvatarConfigurations = module7.useUserAvatarConfigurations
local useProfileFrames = module7.useProfileFrames
local useProfileFramesGating = module7.useProfileFramesGating
local saveEditProfileImage = module7.saveEditProfileImage

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local v5 = {
	title = "Feature.RobloxSubscription.Heading.OnboardingLook",
	body = "Feature.RobloxSubscription.Description.OnboardingLook",
	appThemes = "Feature.RobloxSubscription.Label.AppThemes",
	profileFrames = "Feature.RobloxSubscription.Label.ProfileFrames",
	noProfileFrame = "Feature.RobloxSubscription.Label.NoProfileFrame",
	shuffle = "Feature.RobloxSubscription.Action.TryAnotherLook",
	reset = "Feature.RobloxSubscription.Action.ResetLook"
}

local random = Random.new()

local function findFrameItem(items, p2)
	if p2 == nil then
		return nil
	end

	for k, item in items do
		if item.id == p2 then
			return item
		end
	end

	return nil
end

local function useRobloxSubscriptionOnboardingSheetViewModel(data)
	local theme = data.theme
	local onClose = data.onClose
	local onAppThemesActivated = data.onAppThemesActivated
	local onProfileFramesActivated = data.onProfileFramesActivated
	local onDismiss = data.onDismiss

	local v6 = module14(v5)
	local v7 = useLocalUserId()

	local v8 = useSignalState(module8.RobloxSubscriptionSignals.get().getHasRobloxSubscription)

	local v9, v10, v11, v12 = useUserAvatarConfigurations(v7)
	local v13 = useProfileFrames()
	local v14 = useProfileFramesGating()
	local v15 = module9.get()
	local v16 = useSignalState(v15.getOriginalLook)

	local ref = module.useRef(nil)

	local state, setState = module.useState(nil)

	local ref2 = module.useRef(theme.currentKey)
	local ref3 = module.useRef(nil)

	local ref4 = if module17 then module.useRef(module16.Dismissed) else nil

	local ref5 = if module17 then module.useRef(false) else nil
	local v17

	if fFlagRobloxSubscriptionOnboardingSnackbar then
		v17 = module.useCallback(function()
			onClose()

			if onDismiss then
				onDismiss()
			end
		end, { onClose, onDismiss })
	else
		v17 = onClose
	end

	module.useEffect(function()
		module11(module10.RobloxSubscriptionOnboardingSheetImpressedCounter)

		if module17 then
			module12(module15.Impressed)
		end

		return function()
			local current = ref3.current

			if current then
				current()
			end
		end
	end, {})

	local v18 = if state then state.frameAssetId else v10
	local currentKey = theme.currentKey

	local v19 = v8 and not (v11 or v12 or v13.isLoading or v14.isAmpLoading)

	local v20 = v19 and not theme.isSaving

	local v21 = v14.shouldShowFrames and not v12
	local canEquipFrame = v21 and v14.canEquipFrame

	if module17 then
		module.useEffect(function()
			if v19 and not ref5.current then
				ref5.current = true
				module12(module15.LookLoaded, {
					themeKey = currentKey,
					frameAssetId = v18
				})
			end
		end, { v19, currentKey, v18 })
	end

	local useEffect = module.useEffect
	local function fn()
		function ref3.current()
			if module17 then
				local v22

				if v19 then
					v22 = { themeKey = currentKey, frameAssetId = 0 }

					local v23 = if state and canEquipFrame then state.frameAssetId else v10
					v22.frameAssetId = v23
				end

				module12(module15.Closed, v22, {
					exitReason = ref4.current,
					showsThemes = theme.showsThemes,
					showsFrames = v21
				})
			end

			if theme.showsThemes and currentKey ~= ref2.current then
				theme.equipTheme(currentKey, ref2.current)
			end

			if state == nil or not canEquipFrame or state.frameAssetId == v10 then
				return
			end

			local frameAssetId = state.frameAssetId
			task.spawn(function()
				if not saveEditProfileImage({
					emoteAssetId = v9.emoteAssetId,
					profileFrameAssetId = not frameAssetId and 0 or tonumber(frameAssetId),
					cameraDistanceScale = v9.distanceScale,
					cameraYRotDeg = v9.yRotDeg,
					fieldOfViewDeg = v9.fieldOfViewDeg,
					localUserId = v7
				}) then
					module11(module10.RobloxSubscriptionOnboardingSheetFrameSaveFailedCounter)

					if module17 then
						module12(module15.FrameSaveFailed, {
							themeKey = currentKey,
							frameAssetId = frameAssetId
						})
					end
				end
			end)
		end
	end

	local v23 = if module17 then v19 else nil
	useEffect(fn, {
		theme,
		currentKey,
		state,
		canEquipFrame,
		v10,
		v9,
		v7,
		v23,
		if module17 then v21 else nil
	})

	local v25 = module.useCallback(function(p2)
		if theme.showsThemes and p2.themeKey ~= currentKey then
			theme.previewTheme(p2.themeKey)
		end

		if canEquipFrame and p2.frameAssetId ~= v18 then
			setState({ frameAssetId = p2.frameAssetId })
		end

		if not module17 then
			return nil
		end

		local v27 = if theme.showsThemes then p2.themeKey else currentKey
		local v28 = if canEquipFrame then p2.frameAssetId else v18
		return { themeKey = v27, frameAssetId = v28 }
	end, { theme, currentKey, v18, canEquipFrame })

	local frameItems = v13.frameItems
	local v26 = module.useCallback(function()
		local ids = {}

		if canEquipFrame then
			for k, frameItem in frameItems do
				table.insert(ids, frameItem.id)
			end
		end

		return v25((module13({ themeKey = currentKey, frameAssetId = v18 }, {
			themeKeys = not theme.showsThemes and {} or theme.shuffleKeys,
			frameAssetIds = ids
		}, random)))
	end, { v25, frameItems, canEquipFrame, theme, currentKey, v18 })

	module.useEffect(function()
		if not v20 or v15.getOriginalLook(false) ~= nil then
			return
		end

		v15.setOriginalLook({ themeKey = currentKey, frameAssetId = v18 })
		local v27 = v26()

		if module17 then
			module12(module15.LookAutoApplied, v27)
		end
	end, { v20, currentKey, v18, v26, v15.getOriginalLook, v15.setOriginalLook })

	local v27 = module.useCallback(function()
		local current = ref.current

		if current then
			current.close()
		else
			v17()
		end
	end, { v17 })

	local v28 = module.useCallback(function()
		module11(module10.RobloxSubscriptionOnboardingSheetShuffleClickedCounter)

		local v29 = v26()

		if module17 then
			module12(module15.LookShuffled, v29)
		end
	end, { v26 })

	local v29 = module.useCallback(function()
		if v16 == nil then
			return
		end

		module11(module10.RobloxSubscriptionOnboardingSheetResetClickedCounter)

		local v30 = v25(v16)

		if module17 then
			module12(module15.LookReset, v30)
		end
	end, { v16, v25 })

	local v30 = module.useCallback(function()
		module11(module10.RobloxSubscriptionOnboardingSheetAppThemesClickedCounter)

		if module17 then
			ref4.current = module16.AppThemes
		end

		onAppThemesActivated()
	end, { onAppThemesActivated })

	local v31 = module.useCallback(function()
		module11(module10.RobloxSubscriptionOnboardingSheetProfileFramesClickedCounter)

		if module17 then
			ref4.current = module16.ProfileFrames
		end

		onProfileFramesActivated(v18)
	end, { onProfileFramesActivated, v18 })

	local v32 = module.useMemo(function()
		local v33 = {}
		v33[focusNavigationEventNameEnum.NavigateBack] = {
			handler = module4.onRelease(function(object)
				object:cancel()
				v27()
			end)
		}

		return v33
	end, { v27 })

	local v33 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = navigateBacks,
		eventHandlers = v32,
		isAutoFocusRoot = true,
		isFocusable = true
	})
	local v34

	if v18 ~= nil then
		for k, frameItem in frameItems do
			if frameItem.id == v18 then
				v34 = frameItem
				break
			end
		end
	end

	local v35 = iconName.CircleSlash
	local previewImage

	if v21 and v18 then
		previewImage = v34 and (v34.previewImage or v34.image)
			or getRbxThumb(thumbnailType.Asset, v18, thumbnailSize.Large)
		v35 = v34 and v34.image or getRbxThumb(thumbnailType.Asset, v18, thumbnailSize.Medium)
	end

	local v36 = not (v16 == nil or v16.themeKey ~= currentKey) and v16.frameAssetId == v18

	local v37 = {
		sheetRef = ref,
		focusRootRef = v33,
		onClose = v17,
		titleText = v6.title,
		bodyText = v6.body,
		headshotImage = getRbxThumb(thumbnailType.AvatarHeadShot, v7, thumbnailSize.Large),
		frameImage = previewImage,
		themeRow = theme.showsThemes and {
			title = v6.appThemes,
			metadata = theme.getLabel(currentKey),
			swatchColor = theme.getSwatchColor(currentKey),
			onActivated = v30
		} or nil,
		frameRow = 0,
		shuffleText = 0,
		resetText = 0,
		isShuffleDisabled = 0,
		isResetDisabled = 0,
		onShuffle = 0,
		onReset = 0
	}
	local v38

	if v21 then
		v38 = { title = v6.profileFrames, metadata = 0, leading = 0, onActivated = 0 }
		local v39 = if v18 == nil then v6.noProfileFrame elseif v34 then v34.label else nil
		v38.metadata = v39

		v38.leading = v35
		v38.onActivated = v31
	end

	v37.frameRow = v38

	v37.shuffleText = v6.shuffle
	v37.resetText = v6.reset
	v37.isShuffleDisabled = not v20
	v37.isResetDisabled = not v20 or v16 == nil or v36
	v37.onShuffle = v28
	v37.onReset = v29
	return v37
end

return useRobloxSubscriptionOnboardingSheetViewModel
