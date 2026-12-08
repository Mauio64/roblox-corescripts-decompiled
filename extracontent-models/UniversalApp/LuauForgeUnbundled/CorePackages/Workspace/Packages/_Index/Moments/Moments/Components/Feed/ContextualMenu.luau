local Players = game:GetService("Players")

local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/FocusNavigationUtils")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/InputHandlers")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactFocusNavigation")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactUtils")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
local speaker = BuilderIcons.Icon.Speaker
local speakerSlash = BuilderIcons.Icon.SpeakerSlash
local threeDotsVertical = BuilderIcons.Icon.ThreeDotsVertical

local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local iconButton = Foundation.IconButton
local menu = Foundation.Menu
local view = Foundation.View
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local useLocalization = Localization.Hooks.useLocalization
local useToggleState = MomentsCommon.Hooks.useToggleState

local checkDebugAccess = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/checkDebugAccess")
local getPostFeedItemId = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/getPostFeedItemId")
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local reportMomentsEngagement = MomentsCommon.Analytics.reportMomentsEngagement
local eventNames = MomentsCommon.Analytics.EventNames
local recommendationSource = MomentsCommon.Analytics.RecommendationSource
local reportModalCovering = MomentsCommon.Media.reportModalCovering
local accountSettingsCovering = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/accountSettingsCovering")
local getMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local makeFeedActionFields = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/makeFeedActionFields")
local makeRecommendationAttribution = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/makeRecommendationAttribution")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/RecommendationContentType")
local reportMoment = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Moderation/reportMoment")
local useFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedContext").useFeed

local useMomentsSession = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/MomentsSessionContext").useMomentsSession
local GetMomentsPreferencesStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsPreferencesStore")
local GetModeratedItemsStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetModeratedItemsStore")
local GetToastStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore")

local SignalActionType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Enums/SignalActionType")
local fFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local fFlagMomentsRenderAvatarPostsInFeed = SharedFlags.FFlagMomentsRenderAvatarPostsInFeed
local fFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local defineFastFlag = game:DefineFastFlag("MomentsUseSmallOverflowMenu", false)
local defineFastFlag2 = game:DefineFastFlag("MomentsReportButtonAnalytics", false)
local FFlagMomentsContextualMenuFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsContextualMenuFocusNavigation")

local FFlagMomentsPersonalizedRecommendationsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsPersonalizedRecommendationsEntryPoint")
local FFlagMomentsCreatorAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorAnalytics")
local FFlagMomentsRecommendationContentType = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsRecommendationContentType")
local getPostInsightsPageStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/getPostInsightsPageStore")
local postInsightsStrings = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/postInsightsStrings")
local PostInsightsCoachmark = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/PostInsightsCoachmark")
local dismissPostInsightsCoachmark = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/dismissPostInsightsCoachmark")
local FFlagMomentsOverflowButtonAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsOverflowButtonAnalytics")
local getFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/createMomentStore")
local ReportMomentDialog = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/ReportMomentDialog")
local IpReportConfirmationDialog = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/IpReportConfirmationDialog")

local useMomentsHost = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/MomentsHostContext").useMomentsHost

local localPlayer = Players.LocalPlayer

local function isOwnMoment(p2): boolean
	local creatorId = p2.creatorId
	local v5 = if localPlayer then localPlayer.UserId else nil
	return creatorId == v5
end

local v5 = {
	showDetails = "Feature.Moments.Action.ShowDetails",
	hideDetails = "Feature.Moments.Action.Hide",
	expand = "Feature.Moments.Action.Expand",
	minimize = "Feature.Moments.Action.Minimize",
	report = "Feature.Moments.Action.Report",
	delete = "Feature.Moments.Action.Delete",
	reportSubmittedTitle = "Feature.Moments.Label.ReportSubmittedTitle",
	reportSubmittedBody = "Feature.Moments.Label.ReportSubmittedBody"
}

local frozen = table.freeze({
	label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
})

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function useContextualMenuFocusNavigation(enabled, isDisabled, disable)
	local GuiService = game:GetService("GuiService")
	local v6 = ReactFocusNavigation.useFocusGuiObject()
	local v7 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry(focusNavigableSurfaceIdentifierEnum.ModerationOverlay)

	local v8 = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry(focusNavigableSurfaceIdentifierEnum.CentralOverlay)

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local v9 = not (v8 == nil) and (ref.current == nil or not ref.current:IsDescendantOf(v8))

	local v10 = React.useCallback(function()
		local selectedCoreObject = GuiService.SelectedCoreObject
		local current = ref2.current
		local v11

		if current == nil or selectedCoreObject == nil then
			v11 = false
		else
			v11 = selectedCoreObject == current or selectedCoreObject:IsDescendantOf(current)
		end

		disable()

		if v11 and ref.current ~= nil and not isDisabled then
			v6(ref.current, false)
		end
	end, { GuiService, disable, v6, isDisabled })

	local v11 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					v10()
					object:cancel()
				end)
			}
		}
	end, { v10 })

	local v13 = {
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = enabled,
		isAutoFocusRoot = 0,
		shouldRestoreFocus = false,
		eventMap = 0,
		eventHandlers = 0
	}

	if enabled then
		enabled = v7 == nil and not v9
	end

	v13.isAutoFocusRoot = enabled

	v13.eventMap = navigateBacks
	v13.eventHandlers = v11
	local v14 = useFocusRoot(v13)

	local v15, v16 = ReactFocusNavigation.useDefaultFocusBehavior(v14)
	local v17 = useFocusOnMount(v15)
	return {
		menuRef = ReactUtils.useComposedRef(v16, ref2),
		defaultFocusRef = v17,
		triggerRef = ref,
		closeMenu = v10
	}
end

return function(props)
	local v6 = useLocalization(v5)

	local v7 = not FFlagMomentsCreatorAnalytics and "" or useLocalization(postInsightsStrings.MENU_KEYS).analytics

	local v8 = not FFlagMomentsPersonalizedRecommendationsEntryPoint and "" or useLocalization(frozen).label

	local v9 = useFeed()
	local v10

	if FFlagMomentsPersonalizedRecommendationsEntryPoint then
		v10 = SignalsReact.useSignalState(getMomentsCapabilities(false).getCanShowPersonalizedRecommendationsEntryPoint)
	else
		v10 = false
	end

	local v11 = fFlagMomentsRenderAvatarPostsInFeed

	if v11 then
		v11 = not (props.moment.postAsset == nil) and props.moment.postAsset.isAvatar == true
	end

	local v12 = fFlagMomentsServeEDPVideos and props.moment.entityType == "edpVideo"

	local openMomentsFeedReport = useMomentsHost().openMomentsFeedReport
	local v13 = useToggleState()

	local v14 = v13.disable
	local menuRef, defaultFocusRef, triggerRef

	if FFlagMomentsContextualMenuFocusNavigation then
		local v15 = useContextualMenuFocusNavigation(v13.enabled, props.isDisabled, v13.disable)
		menuRef = v15.menuRef
		defaultFocusRef = v15.defaultFocusRef
		triggerRef = v15.triggerRef
		v14 = v15.closeMenu
	else
		defaultFocusRef = nil
	end

	local state, setState = React.useState(false)
	local state2 = nil
	local v15 = nil
	local v16, v17, v18

	if fFlagMomentsServeEDPVideos then
		local setState2
		state2, setState2 = React.useState(false)
		v15 = setState2

		local ref = React.useRef(nil)

		v16 = React.useCallback(function(current)
			ref.current = current
			v15(true)
		end, {})

		v17 = React.useCallback(function()
			ref.current = nil
			v15(false)
		end, {})

		v18 = React.useCallback(function()
			local current = ref.current
			v17()

			if current then
				current()
			end
		end, { v17 })
	else
		v16 = nil
		v17 = nil
	end

	local state3, setState2 = React.useState(false)
	local state4, setState3 = React.useState("------")

	local useCallback = React.useCallback
	local function fn()
		if v13.enabled then
			v14()
			return
		end

		v13.enable()

		if FFlagMomentsOverflowButtonAnalytics then
			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v20 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v21 = makeFeedActionFields(momentId, feedItemId, v20, "overflow")

			if v21 ~= nil then
				local creatorId = props.moment.creatorId
				local v22 = if localPlayer then localPlayer.UserId else nil

				v21.isOwnMoment = tostring(creatorId == v22)
				fireAnalyticsEvent(eventNames.FeedOverflowButtonPressed, v21)
			end
		end
	end

	local enabled = v13.enabled
	local enable = v13.enable

	local v21 = if FFlagMomentsOverflowButtonAnalytics then props.moment else false
	local v22 = useCallback(fn, { enabled, enable, v14, v21 })

	local v23 = useMomentsSession()
	local v24 = GetMomentsPreferencesStore(false)
	local v25 = GetModeratedItemsStore(false)
	local v26 = GetToastStore(false)

	local v27 = SignalsReact.useSignalState(v23.getHideDetails)
	local v28 = SignalsReact.useSignalState(v24.getMinimized)

	local v29 = React.useCallback(function()
		v14()
		v23.toggleFeedDetailVisibility()
		fireAnalyticsEvent(eventNames.FeedHideDetailsButtonPressed, {
			momentId = props.moment.momentId
		})
	end, { props.moment, v14, v23.toggleFeedDetailVisibility })

	local v30 = React.useCallback(function()
		v14()
		v24.toggleFeedScaleType()
		fireAnalyticsEvent(eventNames.FeedMinimizeButtonPressed, {
			momentId = props.moment.momentId
		})
	end, { props.moment, v14, v24.toggleFeedScaleType })

	local v31 = React.useCallback(function()
		if checkDebugAccess() then
			v24.toggleFeedDebugMode()
		end

		v14()
	end, { v14, v24.toggleFeedDebugMode })

	local v32 = React.useCallback(function(p2, p3, p4)
		if not props.moment then
			return nil
		end

		local success, result, v33

		if p4 then
			success = true
			result = true
		else
			success, result, v33 = pcall(function()
				return reportMoment(props.moment.recommendationMetadata.feedItemId, p2):await()
			end)
		end

		local recommendationMetadata = props.moment.recommendationMetadata

		local v36 = if FFlagMomentsRecommendationContentType then props.contentType else nil
		local v37 = makeRecommendationAttribution(recommendationMetadata, nil, v36)

		if v37 then
			local success2, result2 = pcall(function()
				v9.logAction(SignalActionType.Report, v37, {})
			end)

			if not success2 then
				warn("Failed to log action event", result2)
			end
		end

		local v38 = makeFeedActionFields(
			props.moment.momentId,
			recommendationMetadata and recommendationMetadata.feedItemId,
			recommendationMetadata and recommendationMetadata.tracingId,
			"report"
		)

		if v38 then
			fireAnalyticsEvent(eventNames.FeedAbuseReported, v38)
		end

		if not p3 then
			v25.markReported(props.moment.momentId)
			v9.removeCurrentItem()

			v26.triggerToast({
				title = v6.reportSubmittedTitle,
				text = v6.reportSubmittedBody
			})
		end

		if success and result and type(v33) == "table" then
			return v33.reportCode
		end

		return nil
	end, {
		props.moment,
		v9.logAction,
		v9.removeCurrentItem,
		v25.markReported,
		v26.triggerToast,
		v6
	})

	local useCallback2 = React.useCallback
	local function fn2()
		v14()

		if defineFastFlag2 then
			reportMomentsEngagement("report_click")
		end

		local v33 = getPostFeedItemId(props.moment)

		if fFlagMomentsServeEDPVideos and v12 then
			v33 = props.moment.recommendationMetadata.feedItemId
		end

		if v33 and openMomentsFeedReport then
			reportModalCovering.setCovering(true)
			openMomentsFeedReport({
				feedItemId = v33,
				momentId = props.moment.momentId,
				universeId = fFlagMomentsServeEDPVideos and (props.moment.metadata.universeId or 0) or nil,
				onSubmit = function()
					v32(nil, false, true)
				end,
				onClose = function()
					reportModalCovering.setCovering(false)
				end,
				onIpReportCode = function(p2)
					v32(nil, true, true)
					setState3((not p2 or p2 == "") and "------" or p2)
					setState2(true)
				end,
				isEdpVideo = if fFlagMomentsServeEDPVideos then v12 else nil,
				onEdpVideoIpReport = if fFlagMomentsServeEDPVideos then v16 else nil
			})
		else
			if fFlagMomentsServeEDPVideos and v12 then
				return
			end

			setState(true)
		end
	end

	local v35 = if fFlagMomentsServeEDPVideos then v16 else nil
	local v37 = useCallback2(fn2, {
		v14,
		v32,
		openMomentsFeedReport,
		v35,
		props.moment,
		if fFlagMomentsServeEDPVideos then v12 else false
	})

	local v38 = React.useCallback(function()
		setState(false)
	end, {})

	local v39 = React.useCallback(function()
		if setState2 then
			setState2(false)
		end
	end, {})

	local v40 = React.useCallback(function()
		v14()

		local requestDeletion = v23.requestDeletion
		local momentId = props.moment.momentId
		local feedItemId = props.moment.recommendationMetadata
			and props.moment.recommendationMetadata.feedItemId
		local v41 = if props.moment.recommendationMetadata then props.moment.recommendationMetadata.tracingId else nil
		requestDeletion(momentId, feedItemId, v41)
	end, { props.moment, v14, v23.requestDeletion })
	local v41

	if FFlagMomentsCreatorAnalytics then
		v41 = React.useCallback(function()
			v14()

			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v43 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v44 = makeFeedActionFields(momentId, feedItemId, v43, "analytics")

			if v44 ~= nil then
				fireAnalyticsEvent(eventNames.FeedAnalyticsButtonPressed, v44)
			end

			if getFFlagMomentsCoachmarkPersistence() then
				dismissPostInsightsCoachmark()
			end

			if props.momentStore ~= nil then
				getPostInsightsPageStore(false).open({
					moment = props.moment,
					momentStore = props.momentStore
				})
			end
		end, { props.moment, props.momentStore or false, v14 })
	else
		v41 = nil
	end

	local v42

	if FFlagMomentsPersonalizedRecommendationsEntryPoint then
		v42 = React.useCallback(function()
			v14()
			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v44 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v45 = makeFeedActionFields(momentId, feedItemId, v44, "personalized_recommendations")

			if v45 ~= nil then
				fireAnalyticsEvent(eventNames.FeedPersonalizedRecommendationsButtonPressed, v45)
			end

			local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/AccountSettingsEntryPoints")
			AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
				surfaceKey = "Client_Moments_Feed",
				onClosed = function()
					accountSettingsCovering.setCovering(false)
				end
			})

			accountSettingsCovering.setCovering(true)
		end, { props.moment, v14 })
	else
		v42 = nil
	end

	local v43 = React.useCallback(function()
		if props.isDisabled then
			return
		end

		props.playbackVolume.toggle()
	end, { props.isDisabled, props.playbackVolume })

	local v44 = React.useCallback(function()
		if props.isDisabled then
			return
		end

		local v46 = if props.playbackVolume.isMuted then eventNames.FeedUnmuteButtonPressed else eventNames.FeedMuteButtonPressed
		fireAnalyticsEvent(v46, { momentId = props.moment.momentId })

		props.playbackVolume.toggle()
	end, { props.isDisabled, props.playbackVolume, props.moment })

	if props.isFeedMuteButtonAnalyticsEnabled then
		v43 = v44
	end

	local v45 = FFlagMomentsPersonalizedRecommendationsEntryPoint and v10 and v9.recommendationSource == recommendationSource.Trending

	local useMemo = React.useMemo
	local function fn3()
		local v47 = {
			id = "details",
			icon = v27 and "icons/actions/viewOn" or "icons/actions/viewOff",
			ref = defaultFocusRef,
			text = 0,
			onActivated = 0
		}

		local v48 = if v27 then v6.showDetails else v6.hideDetails
		v47.text = v48
		v47.onActivated = v29
		local v46 = { v47 }

		if not v11 then
			local v49 = {
				id = "minimize",
				icon = v28 and "icons/actions/previewExpand" or "icons/actions/previewShrink",
				text = 0,
				onActivated = 0
			}

			local v50 = if v28 then v6.expand else v6.minimize
			v49.text = v50
			v49.onActivated = v30
			table.insert(v46, v49)
		end

		local v49

		if
			props.moment.recommendationMetadata == nil
			or props.moment.recommendationMetadata.feedItemId == nil
		then
			v49 = false
		else
			v49 = props.moment.recommendationMetadata.feedItemId ~= ""
		end

		if fFlagMomentsServeEDPVideos and v12 then
			table.insert(v46, {
				id = "reportAbuse",
				icon = Foundation.Enums.IconName.Flag,
				text = v6.report,
				onActivated = v37
			})
		else
			local creatorId = props.moment.creatorId
			local v50 = if localPlayer then localPlayer.UserId else nil

			if creatorId == v50 or not v49 then
				if
					v49
					and (not fFlagMomentsOptimisticProfilePending or props.moment.status ~= "Pending")
				then
					table.insert(v46, {
						id = "delete",
						icon = "icons/actions/delete",
						text = v6.delete,
						onActivated = v40
					})
				end
			else
				table.insert(v46, {
					id = "reportAbuse",
					icon = Foundation.Enums.IconName.Flag,
					text = v6.report,
					onActivated = v37
				})
			end
		end

		if FFlagMomentsCreatorAnalytics and props.momentStore ~= nil then
			local creatorId = props.moment.creatorId
			local v50 = if localPlayer then localPlayer.UserId else nil

			if creatorId == v50 and v9.recommendationSource == recommendationSource.Profile then
				table.insert(v46, {
					id = "postInsights",
					icon = Foundation.Enums.IconName.ChartThreeVerticalBars,
					text = v7,
					onActivated = v41
				})
			end
		end

		if checkDebugAccess() then
			table.insert(v46, {
				id = "debug",
				icon = "icons/logo/block",
				text = "Toggle Debug Mode",
				onActivated = v31
			})
		end

		local v50 = v42

		if v45 and v50 ~= nil then
			return {
				{ items = v46 },
				{
					items = {
						{
							id = "personalizedRecommendations",
							icon = Foundation.Enums.IconName.Gear,
							text = v8,
							onActivated = v50
						}
					}
				}
			}
		end

		return v46
	end

	local moment2 = props.moment
	local v47 = if fFlagMomentsServeEDPVideos then v12 else false
	local v48 = if FFlagMomentsCreatorAnalytics then props.momentStore or false else false
	local v49 = if FFlagMomentsCreatorAnalytics then v41 or false else false
	local v46 = {
		moment2,
		v27,
		v28,
		v11,
		v6,
		v31,
		v29,
		v30,
		v37,
		v40,
		v47,
		v48,
		v49,
		if FFlagMomentsCreatorAnalytics then v7 else false,
		v45,
		v42 or false,
		nil,
		nil
	}
	local v52 = if FFlagMomentsContextualMenuFocusNavigation then defaultFocusRef or false else false
	v46[17], v46[18] = v8, v52
	local v53 = useMemo(fn3, v46)

	local createElement = React.createElement
	local v55 = {
		align = Foundation.Enums.PopoverAlign.End,
		isOpen = v13.enabled,
		items = v53,
		onPressedOutside = v13.disable,
		ref = menuRef,
		side = Foundation.Enums.PopoverSide.Left,
		size = 0
	}
	local v56 = if defineFastFlag then Foundation.Enums.InputSize.Small else nil
	v55.size = v56
	local element = createElement(menu, v55, {
		ContextualMenuButton = React.createElement(iconButton, {
			icon = threeDotsVertical,
			isDisabled = props.isDisabled,
			onActivated = v22,
			ref = triggerRef,
			size = Foundation.Enums.InputSize.Large,
			testId = "FeedContextualMenuButton"
		})
	})

	if FFlagMomentsCreatorAnalytics and getFFlagMomentsCoachmarkPersistence() and props.momentStore ~= nil then
		local creatorId = props.moment.creatorId
		local v57 = if localPlayer then localPlayer.UserId else nil

		if creatorId == v57 then
			element = React.createElement(
				PostInsightsCoachmark,
				{
					moment = props.moment,
					momentStore = props.momentStore,
					isDisabled = props.isDisabled,
					isMenuOpen = v13.enabled
				},
				element
			)
		end
	end

	local element2 = React.createElement(ReportMomentDialog, {
		isOpen = state,
		onClose = v38,
		onSubmitReport = v32
	})
	local v57

	if state3 then
		v57 = React.createElement(IpReportConfirmationDialog, { reportCode = state4, onClose = v39 })
	end

	local v58

	if fFlagMomentsServeEDPVideos and state2 then
		v58 = React.createElement(require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/EdpVideoIpReportDialog"), {
			onCancel = v17,
			onContinue = v18
		})
	end

	if props.isFeedMuteEnabled then
		local createElement2 = React.createElement
		local v60 = {
			LayoutOrder = props.layoutOrder,
			tag = "col align-x-right auto-xy"
		}

		local createElement3 = React.createElement

		local createElement4 = React.createElement
		local v67 = if props.playbackVolume.isMuted then speakerSlash else speaker
		local v61 = {
			MuteAndMenuRow = createElement3(
				view,
				{
					LayoutOrder = 1,
					tag = "row align-x-right align-y-center gap-xsmall auto-xy"
				},
				{
					FeedMuteButton = createElement4(iconButton, {
						icon = v67,
						isDisabled = props.isDisabled,
						onActivated = v43,
						size = Foundation.Enums.InputSize.Medium,
						testId = "FeedMuteButton"
					}),
					ContextMenuPopover = element
				}
			),
			ReportDialog = element2,
			IpConfirmationDialog = v57,
			EdpVideoIpReportDialog = 0
		}

		if not fFlagMomentsServeEDPVideos then
			v58 = nil
		end

		v61.EdpVideoIpReportDialog = v58
		return createElement2(view, v60, v61)
	else
		local createElement2 = React.createElement
		local v60 = {
			LayoutOrder = props.layoutOrder,
			tag = "col align-x-center auto-xy"
		}

		if not fFlagMomentsServeEDPVideos then
			v58 = nil
		end

		return createElement2(view, v60, {
			ContextMenuPopover = element,
			ReportDialog = element2,
			IpConfirmationDialog = v57,
			EdpVideoIpReportDialog = v58
		})
	end
end
