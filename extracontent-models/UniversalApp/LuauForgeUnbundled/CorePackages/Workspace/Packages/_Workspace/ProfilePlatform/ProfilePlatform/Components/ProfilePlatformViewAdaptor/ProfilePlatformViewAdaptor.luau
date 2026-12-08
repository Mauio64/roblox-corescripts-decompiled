local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local InputUi = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/InputUi")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks")

local useScreenSize = RobloxAppHooks.useScreenSize
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local ProfileTopBar = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfileTopBar")
local useProfileFormFactor = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileFormFactor")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local useProfileScrollContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/ProfileScrollContext/useProfileScrollContext")
local module9 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileCardWidth")
local useProfileCardWidth = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatformCommon").Hooks.useProfileCardWidth
local getPeekViewOpenHeightByProfileType = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/getPeekViewOpenHeightByProfileType")
local getSafeAreaSize = InputUi.getSafeAreaSize
local useProfilePeekViewHeight = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfilePeekViewHeight")
local useShouldShowContextualInformation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useShouldShowContextualInformation")
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Constants")
local Presence = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/Presence")
local convertPresenceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/convertPresenceEnum")
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")

local ProfileModalView = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfilePlatformViewAdaptor/ProfileModalView")
local ProfileFullView = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfilePlatformViewAdaptor/ProfileFullView")
local ProfilePlatformPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfilePlatformPage")
local ProfilePeekView = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfilePlatformViewAdaptor/ProfilePeekView")
local isPeekViewStateFullyOpen = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/isPeekViewStateFullyOpen")
local fFlagProfileInspectAvatarSlideIn = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfileInspectAvatarSlideIn
local fFlagProfileInspectAvatarShopChip = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfileInspectAvatarShopChip
local fFlagProfilePlatformNewProfileHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformNewProfileHeader
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformSeededPymk

local fFlagSwitchProfileWidthHookToSocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSwitchProfileWidthHookToSocialCommon
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FriendsCommon").Hooks.useGetPresenceByUserId
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration").Presence.PresenceStore.get()
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableSplitPane
local v6 = if fFlagEnableSplitPane then require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SplitPane") else nil
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SignalsReact").useSignalState

local v7 = { skipFetch = true }

return function(p2)
	local v8 = useProfileWrapperContext()
	local v9 = useProfileScrollContext()
	local profileType = v8.profileType
	local previousView = v8.navigateTo.previousView
	local v10 = useScreenSize()
	local v11 = useTopBarHeight()
	local mountAsFullView = v8.mountAsFullView or false

	local v12 = React.useCallback(function()
		previousView(false)
	end, { previousView })

	local v13 = React.useCallback(function()
		previousView(true)
	end, { previousView })

	local v14 = useSelector(function(p3)
		return p3.GlobalGuiInset
	end)

	local v15 = useProfileFormFactor()
	local v16 = v15.formFactor == Enums.ProfileFormFactor.Wide
	local v17

	if fFlagEnableSplitPane then
		local v18 = useSignalState(v6.SplitPaneStore.getStore().getSupportPaneModeIfActive)
		v17 = not (v18 == nil) and v6.SplitPaneVariant.getProfileSplitPaneEligibility(v18) ~= nil
	else
		v17 = false
	end

	local v18 = React.useCallback(function()
		return React.createElement(ProfilePlatformPage, {})
	end, {})

	local v19 = fFlagEnableSplitPane and v17

	local v20 = React.useCallback(function()
		return React.createElement(ProfileTopBar, {
			navigateBack = v12,
			transparentBackground = true,
			backgroundTransparency = nil,
			hideNavigationButton = if fFlagEnableSplitPane then v19 else nil
		})
	end, fFlagEnableSplitPane and { v12, v19 } or {})

	local safeAreaSize = getSafeAreaSize(v10, v14)
	local v21

	if fFlagProfilePlatformNewProfileHeader then
		v21 = if fFlagSwitchProfileWidthHookToSocialCommon then useProfileCardWidth() else module9(v16)
	else
		v21 = math.min(safeAreaSize.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH)
	end

	local v22

	if fFlagProfilePlatformNewProfileHeader then
		local profileId = v8.profileId

		useEffectOnMount(function()
			v5.RefreshPresenceByUserId((tostring(profileId)))
		end)
		local v23 = useGetPresenceByUserId(profileId, v7)

		local userPresenceType = v23 and v23.userPresenceType or Presence.Enums.PresenceType.Offline
		local v25 = if v23 and v23.universeId ~= "" then tonumber(v23.universeId) or nil else nil
		v22 = useProfilePeekViewHeight(v21, (useShouldShowContextualInformation((convertPresenceEnum(userPresenceType, v25)))))
	end

	if not fFlagProfilePlatformNewProfileHeader or profileType ~= Enums.ProfileTypes.User then
		v22 = getPeekViewOpenHeightByProfileType(profileType)
	end

	local udim = if safeAreaSize.Y.Offset - v11 < v22 then UDim.new(1, 0) else UDim.new(0, v22)

	if v15.isFullView then
		return React.createElement(ProfileFullView, {
			renderContent = v18,
			navigateBack = v12
		})
	end

	if v16 then
		return React.createElement(ProfileModalView, {
			renderContent = v18,
			renderTopBar = v20,
			topBarHeight = v11,
			viewWidth = v21,
			fillPane = v17,
			navigateBack = v12
		})
	end

	local createElement = React.createElement
	local v24 = {
		bottomDockedContainerHeight = 0,
		briefViewContentHeight = udim,
		contentSlot = v18(),
		fullViewContentHeight = UDim.new(1, 0),
		mountAsFullView = mountAsFullView,
		onClosed = v13,
		onViewStateChanged = (fFlagProfileInspectAvatarSlideIn or fFlagProfileInspectAvatarShopChip or fFlagProfilePlatformSeededPymk) and function(p3)
			if fFlagProfileInspectAvatarSlideIn or fFlagProfileInspectAvatarShopChip then
				v9.setIsPeekViewFullyOpen(isPeekViewStateFullyOpen(p3))
			end

			if fFlagProfilePlatformSeededPymk and v9.setPeekViewState then
				v9.setPeekViewState(p3)
			end
		end or nil,
		peekViewState = 0,
		topBarHeight = 0,
		topBarSlot = 0,
		viewWidth = 0,
		transitionPercentCallback = 0,
		profileType = 0
	}

	local v25 = if fFlagProfilePlatformSeededPymk then v9.peekViewState else nil
	v24.peekViewState = v25
	v24.topBarHeight = v11
	v24.topBarSlot = v20()
	v24.viewWidth = UDim.new(0, safeAreaSize.X.Offset)
	function v24.transitionPercentCallback(p3)
		v9.setPeekViewOpenPercent(p3)
	end

	if not fFlagProfilePlatformNewProfileHeader then
		profileType = nil
	end

	v24.profileType = profileType
	return createElement(ProfilePeekView, v24)
end
