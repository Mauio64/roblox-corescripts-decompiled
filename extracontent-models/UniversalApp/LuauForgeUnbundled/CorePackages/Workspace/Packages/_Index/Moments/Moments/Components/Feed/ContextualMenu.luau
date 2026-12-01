local Players = game:GetService("Players")

local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
local speaker = BuilderIcons.Icon.Speaker
local speakerSlash = BuilderIcons.Icon.SpeakerSlash
local threeDotsVertical = BuilderIcons.Icon.ThreeDotsVertical

local iconButton = Foundation.IconButton
local menu = Foundation.Menu
local view = Foundation.View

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
	local state, setState = React.useState(false)
	local state2 = nil
	local v14 = nil
	local v15, v16, v17

	if fFlagMomentsServeEDPVideos then
		local setState2
		state2, setState2 = React.useState(false)
		v14 = setState2

		local ref = React.useRef(nil)

		v15 = React.useCallback(function(current)
			ref.current = current
			v14(true)
		end, {})

		v16 = React.useCallback(function()
			ref.current = nil
			v14(false)
		end, {})

		v17 = React.useCallback(function()
			local current = ref.current
			v16()

			if current then
				current()
			end
		end, { v16 })
	else
		v15 = nil
		v16 = nil
	end

	local state3, setState2 = React.useState(false)
	local state4, setState3 = React.useState("------")

	local useCallback = React.useCallback
	local function fn()
		if v13.enabled then
			v13.disable()
			return
		end

		v13.enable()

		if FFlagMomentsOverflowButtonAnalytics then
			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v19 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v20 = makeFeedActionFields(momentId, feedItemId, v19, "overflow")

			if v20 ~= nil then
				local creatorId = props.moment.creatorId
				local v21 = if localPlayer then localPlayer.UserId else nil

				v20.isOwnMoment = tostring(creatorId == v21)
				fireAnalyticsEvent(eventNames.FeedOverflowButtonPressed, v20)
			end
		end
	end

	local enabled = v13.enabled
	local enable = v13.enable
	local disable = v13.disable
	local v19 = if FFlagMomentsOverflowButtonAnalytics then props.moment else false
	local v20 = useCallback(fn, { enabled, enable, disable, v19 })

	local v21 = useMomentsSession()
	local v22 = GetMomentsPreferencesStore(false)
	local v23 = GetModeratedItemsStore(false)
	local v24 = GetToastStore(false)

	local v25 = SignalsReact.useSignalState(v21.getHideDetails)
	local v26 = SignalsReact.useSignalState(v22.getMinimized)

	local v27 = React.useCallback(function()
		v13.disable()
		v21.toggleFeedDetailVisibility()
		fireAnalyticsEvent(eventNames.FeedHideDetailsButtonPressed, {
			momentId = props.moment.momentId
		})
	end, { props.moment, v13.disable, v21.toggleFeedDetailVisibility })

	local v28 = React.useCallback(function()
		v13.disable()
		v22.toggleFeedScaleType()
		fireAnalyticsEvent(eventNames.FeedMinimizeButtonPressed, {
			momentId = props.moment.momentId
		})
	end, { props.moment, v13.disable, v22.toggleFeedScaleType })

	local v29 = React.useCallback(function()
		if checkDebugAccess() then
			v22.toggleFeedDebugMode()
		end

		v13.disable()
	end, { v13.disable, v22.toggleFeedDebugMode })

	local v30 = React.useCallback(function(p2, p3, p4)
		if not props.moment then
			return nil
		end

		local success, result, v31

		if p4 then
			success = true
			result = true
		else
			success, result, v31 = pcall(function()
				return reportMoment(props.moment.recommendationMetadata.feedItemId, p2):await()
			end)
		end

		local recommendationMetadata = props.moment.recommendationMetadata

		local v34 = if FFlagMomentsRecommendationContentType then props.contentType else nil
		local v35 = makeRecommendationAttribution(recommendationMetadata, nil, v34)

		if v35 then
			local success2, result2 = pcall(function()
				v9.logAction(SignalActionType.Report, v35, {})
			end)

			if not success2 then
				warn("Failed to log action event", result2)
			end
		end

		local v36 = makeFeedActionFields(
			props.moment.momentId,
			recommendationMetadata and recommendationMetadata.feedItemId,
			recommendationMetadata and recommendationMetadata.tracingId,
			"report"
		)

		if v36 then
			fireAnalyticsEvent(eventNames.FeedAbuseReported, v36)
		end

		if not p3 then
			v23.markReported(props.moment.momentId)
			v9.removeCurrentItem()

			v24.triggerToast({
				title = v6.reportSubmittedTitle,
				text = v6.reportSubmittedBody
			})
		end

		if success and result and type(v31) == "table" then
			return v31.reportCode
		end

		return nil
	end, {
		props.moment,
		v9.logAction,
		v9.removeCurrentItem,
		v23.markReported,
		v24.triggerToast,
		v6
	})

	local useCallback2 = React.useCallback
	local function fn2()
		v13.disable()

		if defineFastFlag2 then
			reportMomentsEngagement("report_click")
		end

		local v31 = getPostFeedItemId(props.moment)

		if fFlagMomentsServeEDPVideos and v12 then
			v31 = props.moment.recommendationMetadata.feedItemId
		end

		if v31 and openMomentsFeedReport then
			reportModalCovering.setCovering(true)
			openMomentsFeedReport({
				feedItemId = v31,
				momentId = props.moment.momentId,
				universeId = fFlagMomentsServeEDPVideos and (props.moment.metadata.universeId or 0) or nil,
				onSubmit = function()
					v30(nil, false, true)
				end,
				onClose = function()
					reportModalCovering.setCovering(false)
				end,
				onIpReportCode = function(p2)
					v30(nil, true, true)
					setState3((not p2 or p2 == "") and "------" or p2)
					setState2(true)
				end,
				isEdpVideo = if fFlagMomentsServeEDPVideos then v12 else nil,
				onEdpVideoIpReport = if fFlagMomentsServeEDPVideos then v15 else nil
			})
		else
			if fFlagMomentsServeEDPVideos and v12 then
				return
			end

			setState(true)
		end
	end

	local disable2 = v13.disable
	local v32 = if fFlagMomentsServeEDPVideos then v15 else nil
	local v34 = useCallback2(fn2, {
		disable2,
		v30,
		openMomentsFeedReport,
		v32,
		props.moment,
		if fFlagMomentsServeEDPVideos then v12 else false
	})

	local v35 = React.useCallback(function()
		setState(false)
	end, {})

	local v36 = React.useCallback(function()
		if setState2 then
			setState2(false)
		end
	end, {})

	local v37 = React.useCallback(function()
		v13.disable()

		local requestDeletion = v21.requestDeletion
		local momentId = props.moment.momentId
		local feedItemId = props.moment.recommendationMetadata
			and props.moment.recommendationMetadata.feedItemId
		local v38 = if props.moment.recommendationMetadata then props.moment.recommendationMetadata.tracingId else nil
		requestDeletion(momentId, feedItemId, v38)
	end, { props.moment, v13.disable, v21.requestDeletion })
	local v38

	if FFlagMomentsCreatorAnalytics then
		v38 = React.useCallback(function()
			v13.disable()

			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v40 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v41 = makeFeedActionFields(momentId, feedItemId, v40, "analytics")

			if v41 ~= nil then
				fireAnalyticsEvent(eventNames.FeedAnalyticsButtonPressed, v41)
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
		end, { props.moment, props.momentStore or false, v13.disable })
	else
		v38 = nil
	end

	local v39

	if FFlagMomentsPersonalizedRecommendationsEntryPoint then
		v39 = React.useCallback(function()
			v13.disable()
			local recommendationMetadata = props.moment.recommendationMetadata

			local momentId = props.moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v41 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v42 = makeFeedActionFields(momentId, feedItemId, v41, "personalized_recommendations")

			if v42 ~= nil then
				fireAnalyticsEvent(eventNames.FeedPersonalizedRecommendationsButtonPressed, v42)
			end

			local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/AccountSettingsEntryPoints")
			AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
				surfaceKey = "Client_Moments_Feed",
				onClosed = function()
					accountSettingsCovering.setCovering(false)
				end
			})

			accountSettingsCovering.setCovering(true)
		end, { props.moment, v13.disable })
	else
		v39 = nil
	end

	local v40 = React.useCallback(function()
		if props.isDisabled then
			return
		end

		props.playbackVolume.toggle()
	end, { props.isDisabled, props.playbackVolume })

	local v41 = React.useCallback(function()
		if props.isDisabled then
			return
		end

		local v43 = if props.playbackVolume.isMuted then eventNames.FeedUnmuteButtonPressed else eventNames.FeedMuteButtonPressed
		fireAnalyticsEvent(v43, { momentId = props.moment.momentId })

		props.playbackVolume.toggle()
	end, { props.isDisabled, props.playbackVolume, props.moment })

	if props.isFeedMuteButtonAnalyticsEnabled then
		v40 = v41
	end

	local v42 = FFlagMomentsPersonalizedRecommendationsEntryPoint and v10 and v9.recommendationSource == recommendationSource.Trending

	local useMemo = React.useMemo
	local function fn3()
		local v44 = {
			id = "details",
			icon = v25 and "icons/actions/viewOn" or "icons/actions/viewOff",
			text = 0,
			onActivated = 0
		}

		local v45 = if v25 then v6.showDetails else v6.hideDetails
		v44.text = v45
		v44.onActivated = v27
		local v43 = { v44 }

		if not v11 then
			local v46 = {
				id = "minimize",
				icon = v26 and "icons/actions/previewExpand" or "icons/actions/previewShrink",
				text = 0,
				onActivated = 0
			}

			local v47 = if v26 then v6.expand else v6.minimize
			v46.text = v47
			v46.onActivated = v28
			table.insert(v43, v46)
		end

		local v46

		if
			props.moment.recommendationMetadata == nil
			or props.moment.recommendationMetadata.feedItemId == nil
		then
			v46 = false
		else
			v46 = props.moment.recommendationMetadata.feedItemId ~= ""
		end

		if fFlagMomentsServeEDPVideos and v12 then
			table.insert(v43, {
				id = "reportAbuse",
				icon = Foundation.Enums.IconName.Flag,
				text = v6.report,
				onActivated = v34
			})
		else
			local creatorId = props.moment.creatorId
			local v47 = if localPlayer then localPlayer.UserId else nil

			if creatorId == v47 or not v46 then
				if
					v46
					and (not fFlagMomentsOptimisticProfilePending or props.moment.status ~= "Pending")
				then
					table.insert(v43, {
						id = "delete",
						icon = "icons/actions/delete",
						text = v6.delete,
						onActivated = v37
					})
				end
			else
				table.insert(v43, {
					id = "reportAbuse",
					icon = Foundation.Enums.IconName.Flag,
					text = v6.report,
					onActivated = v34
				})
			end
		end

		if FFlagMomentsCreatorAnalytics and props.momentStore ~= nil then
			local creatorId = props.moment.creatorId
			local v47 = if localPlayer then localPlayer.UserId else nil

			if creatorId == v47 and v9.recommendationSource == recommendationSource.Profile then
				table.insert(v43, {
					id = "postInsights",
					icon = Foundation.Enums.IconName.ChartThreeVerticalBars,
					text = v7,
					onActivated = v38
				})
			end
		end

		if checkDebugAccess() then
			table.insert(v43, {
				id = "debug",
				icon = "icons/logo/block",
				text = "Toggle Debug Mode",
				onActivated = v29
			})
		end

		local v47 = v39

		if v42 and v47 ~= nil then
			return {
				{ items = v43 },
				{
					items = {
						{
							id = "personalizedRecommendations",
							icon = Foundation.Enums.IconName.Gear,
							text = v8,
							onActivated = v47
						}
					}
				}
			}
		end

		return v43
	end

	local moment2 = props.moment
	local v44 = if fFlagMomentsServeEDPVideos then v12 else false
	local v45 = if FFlagMomentsCreatorAnalytics then props.momentStore or false else false
	local v46 = if FFlagMomentsCreatorAnalytics then v38 or false else false
	local v48 = useMemo(fn3, {
		moment2,
		v25,
		v26,
		v11,
		v6,
		v29,
		v27,
		v28,
		v34,
		v37,
		v44,
		v45,
		v46,
		if FFlagMomentsCreatorAnalytics then v7 else false,
		v42,
		v39 or false,
		v8
	})

	local createElement = React.createElement
	local v50 = {
		align = Foundation.Enums.PopoverAlign.End,
		isOpen = v13.enabled,
		items = v48,
		onPressedOutside = v13.disable,
		side = Foundation.Enums.PopoverSide.Left,
		size = 0
	}
	local v51 = if defineFastFlag then Foundation.Enums.InputSize.Small else nil
	v50.size = v51
	local element = createElement(menu, v50, {
		ContextualMenuButton = React.createElement(iconButton, {
			icon = threeDotsVertical,
			isDisabled = props.isDisabled,
			onActivated = v20,
			size = Foundation.Enums.InputSize.Large,
			testId = "FeedContextualMenuButton"
		})
	})

	if FFlagMomentsCreatorAnalytics and getFFlagMomentsCoachmarkPersistence() and props.momentStore ~= nil then
		local creatorId = props.moment.creatorId
		local v52 = if localPlayer then localPlayer.UserId else nil

		if creatorId == v52 then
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
		onClose = v35,
		onSubmitReport = v30
	})
	local v52

	if state3 then
		v52 = React.createElement(IpReportConfirmationDialog, { reportCode = state4, onClose = v36 })
	end

	local v53

	if fFlagMomentsServeEDPVideos and state2 then
		v53 = React.createElement(require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/EdpVideoIpReportDialog"), {
			onCancel = v16,
			onContinue = v17
		})
	end

	if props.isFeedMuteEnabled then
		local createElement2 = React.createElement
		local v55 = {
			LayoutOrder = props.layoutOrder,
			tag = "col align-x-right auto-xy"
		}

		local createElement3 = React.createElement

		local createElement4 = React.createElement
		local v62 = if props.playbackVolume.isMuted then speakerSlash else speaker
		local v56 = {
			MuteAndMenuRow = createElement3(
				view,
				{
					LayoutOrder = 1,
					tag = "row align-x-right align-y-center gap-xsmall auto-xy"
				},
				{
					FeedMuteButton = createElement4(iconButton, {
						icon = v62,
						isDisabled = props.isDisabled,
						onActivated = v40,
						size = Foundation.Enums.InputSize.Medium,
						testId = "FeedMuteButton"
					}),
					ContextMenuPopover = element
				}
			),
			ReportDialog = element2,
			IpConfirmationDialog = v52,
			EdpVideoIpReportDialog = 0
		}

		if not fFlagMomentsServeEDPVideos then
			v53 = nil
		end

		v56.EdpVideoIpReportDialog = v53
		return createElement2(view, v55, v56)
	else
		local createElement2 = React.createElement
		local v55 = {
			LayoutOrder = props.layoutOrder,
			tag = "col align-x-center auto-xy"
		}

		if not fFlagMomentsServeEDPVideos then
			v53 = nil
		end

		return createElement2(view, v55, {
			ContextMenuPopover = element,
			ReportDialog = element2,
			IpConfirmationDialog = v52,
			EdpVideoIpReportDialog = v53
		})
	end
end
