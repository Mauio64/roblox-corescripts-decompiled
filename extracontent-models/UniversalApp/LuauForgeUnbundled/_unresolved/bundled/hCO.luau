local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module4 = require("@luauforge/bundled/hkB")
local module5 = require("@luauforge/bundled/fYm")

local fFlagAXPhotoboothMomentsCurrentAvatarTile = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPhotoboothMomentsCurrentAvatarTile

local fFlagAXAvatarMomentsCreation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarMomentsCreation
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagMomentsRenderCreatePostStatus = SharedFlags.FFlagMomentsRenderCreatePostStatus
local fFlagMomentsAvatarLookPublishErrors = SharedFlags.FFlagMomentsAvatarLookPublishErrors

local module7 = require("@luauforge/bundled/hkz")
local module8 = require("@luauforge/bundled/hCP")
local module9 = require("@luauforge/bundled/hCQ")
local module10 = require("@luauforge/bundled/hCS")
local module11 = require("@luauforge/bundled/hCT")
local module12 = require("@luauforge/bundled/hCV")
local fullView = AvatarExperienceCommon.Enums.FullView
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local module13 = require("@luauforge/bundled/dPe")
local module14 = require("@luauforge/bundled/dJI")
local module15 = require("@luauforge/bundled/dPm")

local photoboothMomentsPage = module4.Components.PhotoboothMomentsPage
local module16 = require("@luauforge/bundled/him")

local v5 = {
	["Feature.Avatar.Message.LookApiInvalidEmoteOrBackground"] = "Feature.Avatar.Message.LookApiInvalidEmoteOrBackground",
	["Feature.Avatar.Message.LookApiItemNotPubliclyVisible"] = "Feature.Avatar.Message.LookApiItemNotPubliclyVisible",
	["Feature.Avatar.Message.LookApiPlusIneligibleBackground"] = "Feature.Avatar.Message.LookApiPlusIneligibleBackground",
	["Feature.Avatar.Message.LookApiUnownedBackground"] = "Feature.Avatar.Message.LookApiUnownedBackground",
	["Feature.Avatar.Message.LookApiUnownedEmote"] = "Feature.Avatar.Message.LookApiUnownedEmote"
}

local function getMomentsDestination(p2)
	if not module5.canRenderNativeMoments(p2) then
		return nil
	end

	if p2.isTabEnabled and not (AppCommonLib.isSpatial() or AppCommonLib.isTenFootInterface()) then
		return module15.Moments
	end

	return module15.MomentsImmersive
end

local function PhotoboothMomentsScreen()
	local v6, v7 = module7()
	local v8 = if fFlagMomentsRenderCreatePostStatus then useDispatch() else nil
	local v9 = if fFlagAXAvatarMomentsCreation then useNavigation() else nil
	local v10 = if fFlagAXAvatarMomentsCreation then module5.Hooks.useMomentsGating() else nil
	local ref = if fFlagAXAvatarMomentsCreation then React.useRef(0) else nil
	local v11 = useStore()
	local state, setState, state2, setState2

	if fFlagAXAvatarMomentsCreation then
		state, setState = React.useState(nil)
		state2, setState2 = React.useState(nil)
	else
		setState2 = nil
		setState = nil
		state2 = nil
	end

	local v12

	if fFlagMomentsRenderCreatePostStatus then
		v12 = useLocalization({
			publishedTitle = "Feature.Moments.Title.MomentPosting",
			publishedBody = "Feature.Moments.Body.MomentPosting",
			failedTitle = "Feature.Moments.Label.MomentFailedToPostTitle",
			failedBody = "Feature.Moments.Label.MomentFailedToPostBody"
		})
	else
		v12 = nil
	end

	local v13 = if fFlagMomentsAvatarLookPublishErrors then useLocalization(v5) else nil

	local v14 = React.useState(function(): boolean
		return next(v11:getState().AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems or {}) ~= nil
	end)

	local v15 = module8()
	local v16 = module9()
	local v17 = module10()

	local v18 = module11()
	local v19 = if fFlagAXAvatarMomentsCreation then module12() else nil

	local v20 = React.useCallback(function(p2)
		local v22 = if p2 then fullView.None else fullView.SceneFullView
		v7(v22)
	end, { v7 })
	local v21

	if fFlagAXAvatarMomentsCreation then
		v21 = React.useCallback(function()
			ref.current += 1
			setState2(ref.current)
			setState(v19)
		end, { v19 })
	end

	local v22

	if fFlagAXAvatarMomentsCreation then
		v22 = React.useCallback(function(): boolean
			return state2 == ref.current
		end, { state2 })
	else
		v22 = nil
	end

	local v23

	if fFlagAXAvatarMomentsCreation then
		local useCallback = React.useCallback
		local function fn()
			if not v22() then
				return
			end

			local module17 = require("@luauforge/bundled/hCW")
			ref.current += 1
			setState2(nil)
			setState(nil)
			module17.resetCreationFlow(module17.Enums.CreationFlowState.Preview)
		end

		v23 = useCallback(fn, { if fFlagAXAvatarMomentsCreation then v22 else nil })
	end

	if fFlagAXAvatarMomentsCreation then
		local v24 = state ~= nil
		React.useEffect(function()
			if v24 then
				return function()
					local module17 = require("@luauforge/bundled/hCW")
					ref.current += 1

					module17.resetCreationFlow(module17.Enums.CreationFlowState.Preview)
				end
			end
		end, { v24 })
	end

	local v24

	if fFlagMomentsRenderCreatePostStatus then
		local useCallback = React.useCallback
		local function fn(p2, p3)
			local v25

			if fFlagMomentsAvatarLookPublishErrors and v13 ~= nil and not p2 and p3 ~= nil then
				v25 = v13[p3]
			end

			if not fFlagMomentsAvatarLookPublishErrors or type(v25) ~= "string" or v25 == "" then
				v25 = v12.failedBody
			end

			local v29 = if p2 then v12.publishedTitle else v12.failedTitle

			if p2 then
				v25 = v12.publishedBody
			end

			local v30 = if p2 then module14.SuccessConfirmation else module14.NetworkingError
			v8(module13({
				toastMessage = v29,
				toastSubMessage = v25,
				isLocalized = true,
				toastType = v30
			}))

			if fFlagAXAvatarMomentsCreation and p2 and state2 == ref.current and v9.isFocused() then
				local v31 = v10
				local v32

				if module5.canRenderNativeMoments(v31) then
					if v31.isTabEnabled and not (AppCommonLib.isSpatial() or AppCommonLib.isTenFootInterface()) then
						v32 = module15.Moments
					else
						v32 = module15.MomentsImmersive
					end
				end

				if v32 ~= nil then
					v9.navigate(v32, { source = "watch_tab" })
				end
			end
		end

		local v26 = if fFlagMomentsAvatarLookPublishErrors then v13 else false
		local v27 = if fFlagAXAvatarMomentsCreation then v9 else nil
		local v28 = if fFlagAXAvatarMomentsCreation then v10 else nil
		v24 = useCallback(fn, {
			v8,
			v12,
			v26,
			v27,
			v28,
			if fFlagAXAvatarMomentsCreation then state2 else nil
		})
	end

	local createElement = React.createElement
	local v26 = {
		onPanelCoversSceneChanged = v20,
		avatars = v15.avatars,
		hasMoreAvatars = v15.hasMore,
		onAvatarsEndReached = v15.loadMore,
		currentAvatarThumbnailUrl = 0,
		emotes = 0,
		hasMoreEmotes = 0,
		onEmotesEndReached = 0,
		backgrounds = 0,
		hasMoreBackgrounds = 0,
		onBackgroundsEndReached = 0,
		isEmotesDisabled = 0,
		didResetTryOns = 0,
		onContinue = 0
	}

	local v27 = if fFlagAXPhotoboothMomentsCurrentAvatarTile then v15.currentAvatarThumbnailUrl else nil
	v26.currentAvatarThumbnailUrl = v27

	v26.emotes = v16.emotes
	v26.hasMoreEmotes = v16.hasMore
	v26.onEmotesEndReached = v16.loadMore
	v26.backgrounds = v17.backgrounds
	v26.hasMoreBackgrounds = v17.hasMore
	v26.onBackgroundsEndReached = v17.loadMore
	v26.isEmotesDisabled = v18.isEmotesDisabled
	v26.didResetTryOns = v14
	v26.onContinue = v21
	local element = createElement(photoboothMomentsPage, v26)

	if not fFlagAXAvatarMomentsCreation then
		return element
	end

	local module17 = require("@luauforge/bundled/hCW")

	local createElement2 = React.createElement
	local fragment = React.Fragment
	local v30

	if state ~= nil then
		local createElement3 = React.createElement
		local view = Foundation.View

		local createElement4 = React.createElement
		local creationFlowScreen = module17.CreationFlowScreen
		local v33 = {
			excludeGallery = true,
			initialAvatarMoment = state,
			canDismissCreationFlow = v22,
			onExit = v23,
			onPublishFinished = nil
		}

		if not fFlagMomentsRenderCreatePostStatus then
			v24 = nil
		end

		v33.onPublishFinished = v24
		v30 = createElement3(view, { tag = "size-full", ZIndex = 400 }, {
			Screen = createElement4(creationFlowScreen, v33)
		})
	end

	return createElement2(fragment, nil, { Page = element, CreationFlow = v30 })
end

return module16(PhotoboothMomentsScreen)
