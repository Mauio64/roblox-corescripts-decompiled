local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Foundation")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/MomentsCommon")
local Moments = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Moments")
local GenericAbuseReporting = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/GenericAbuseReporting")
local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/CentralOverlay")
local openGameDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/GameDetail").OpenGameDetails
local useOpenBlockingModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/MomentsCommon/useOpenBlockingModal")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags")
local fFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local fFlagEnableMomentsCommentReporting = SharedFlags.FFlagEnableMomentsCommentReporting
local fFlagEnableMomentsCommentBlocking = SharedFlags.FFlagEnableMomentsCommentBlocking
local fFlagAbuseReportSubmissionTargetV4 = SharedFlags.FFlagAbuseReportSubmissionTargetV4
local fFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local fFlagAbuseReportAttributes = SharedFlags.FFlagAbuseReportAttributes
local fFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local fFlagProfileMomentsFeedAboveSplitPane = SharedFlags.FFlagProfileMomentsFeedAboveSplitPane

local splitPaneStore = if fFlagProfileMomentsFeedAboveSplitPane then require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SplitPane").SplitPaneStore else nil

local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SignalsReact").useSignalState

local view = Foundation.View

local useScreenSize = RobloxAppHooks.useScreenSize
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local abuseVector = GenericAbuseReporting.Enums.AbuseVector
local openDynamicAbuseReport = GenericAbuseReporting.Thunks.OpenDynamicAbuseReport
local closeCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local eventNames = MomentsCommon.Analytics.EventNames

local useNavigation = Navigation.useNavigation
local reportEdpVideo = Moments.reportEdpVideo

local momentsImmersivePresentation = Moments.MomentsImmersivePresentation
local immersiveFeedKind = Moments.Constants.ImmersiveFeedKind

local reportMoment = Moments.reportMoment

local function MomentsFeedPageImmersive()
	local v5 = useNavigation()
	local param = v5.getParam("extraProps")

	local v6 = not (param and param.targetUserId) and 0 or param.targetUserId
	local v7 = not (param and param.initialIndex) and 1 or param.initialIndex
	local initialMomentId

	if fFlagMomentsOptimisticProfilePending and param ~= nil then
		initialMomentId = param.initialMomentId
	end

	local v8 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.ProfileClosePressed, { userId = tostring(v6) })

		v5.goBack()
	end, { v5.goBack, v6 })

	local v9 = useDispatch()
	local function fn(data)
		if fFlagMomentsServeEDPVideos and data.isEdpVideo then
			local flag = false
			local function openEdpVideoIpReportDialog(p2)
				flag = true
				data.onClose()
				v9(closeCentralOverlay())

				if data.onEdpVideoIpReport then
					data.onEdpVideoIpReport(function()
						v9(openGameDetails(data.universeId, v5, {
							mountAsFullView = true,
							showBackButton = true
						}))
					end)
				end

				return {}
			end

			local v12 = {
				abuseVector = abuseVector.MomentsFeed,
				targetId = 0,
				attributes = 0,
				analyticsTargetId = 0,
				onSubmit = 0,
				onClose = 0,
				clientActionHandlers = 0
			}
			local v13 = if not fFlagAbuseReportAttributes then data.feedItemId else nil
			v12.targetId = v13
			v12.attributes = fFlagAbuseReportAttributes
				and { targetId = data.feedItemId, isEdpVideo = true }
				or nil

			local v14 = if fFlagAbuseReportAttributes then data.feedItemId else nil
			v12.analyticsTargetId = v14
			function v12.onSubmit()
				if flag then
					return
				end

				data.onSubmit()
			end
			function v12.onClose()
				data.onClose()
				v9(closeCentralOverlay())
			end
			v12.clientActionHandlers = {
				["moments-edp-video"] = reportEdpVideo,
				["moments-edp-video-ip"] = openEdpVideoIpReportDialog
			}
			v9(openDynamicAbuseReport(v12))
		else
			local flag = false
			local function submitMomentsIp(p2)
				flag = true

				local function showConfirmation(p3)
					data.onClose()
					v9(closeCentralOverlay())

					if data.onIpReportCode then
						data.onIpReportCode(p3)
					end
				end
				return reportMoment(data.feedItemId, "IntellectualProperty"):andThen(function(p3)
					local reportCode = p3.reportCode
					data.onClose()
					v9(closeCentralOverlay())

					if data.onIpReportCode then
						data.onIpReportCode(reportCode)
					end

					return p3
				end, function()
					data.onClose()
					v9(closeCentralOverlay())

					if data.onIpReportCode then
						data.onIpReportCode(nil)
					end
				end)
			end

			v9(openDynamicAbuseReport({
				abuseVector = abuseVector.MomentsFeed,
				targetId = data.feedItemId,
				onSubmit = function()
					if flag then
						return
					end

					data.onSubmit()
				end,
				onClose = function()
					data.onClose()
					v9(closeCentralOverlay())
				end,
				onCustomSubmit = not fFlagAbuseReportSubmissionTargetV4 and function(p2)
					if p2.endpoint == "moments-ip" then
						return submitMomentsIp(p2)
					end

					return nil
				end or nil,
				clientActionHandlers = fFlagAbuseReportSubmissionTargetV4 and {
					["moments-ip"] = submitMomentsIp
				} or nil
			}))
		end
	end

	local v12 = React.useCallback(fn, { v9, if fFlagMomentsServeEDPVideos then v5 else false })
	local v13

	if fFlagEnableMomentsCommentReporting then
		v13 = React.useCallback(function(data)
			local v14 = {
				targetId = data.commentId,
				channelId = data.channelId,
				reportedUserId = data.reportedUserId
			}

			v9(openDynamicAbuseReport({
				abuseVector = abuseVector.MomentComment,
				attributes = v14,
				analyticsTargetId = data.commentId,
				onClose = function()
					v9(closeCentralOverlay())
				end
			}))
		end, { v9 })
	end

	local v14 = if fFlagEnableMomentsCommentBlocking then useOpenBlockingModal(v5) else nil

	local v15 = useScreenSize()
	local v16

	if fFlagProfileMomentsFeedAboveSplitPane then
		v16 = useSignalState(splitPaneStore.getStore().getIsSplitPaneActive)
	else
		v16 = false
	end

	local createElement = React.createElement
	local v19 = if v16 then UDim2.fromScale(1, 1) else UDim2.fromOffset(v15.X, v15.Y)
	return createElement(view, {
		Size = v19,
		backgroundStyle = fFlagProfileRenderAvatarMoments and { Transparency = 1 } or nil,
		tag = {
			["bg-surface-0"] = not fFlagProfileRenderAvatarMoments
		}
	}, {
		Presentation = React.createElement(momentsImmersivePresentation, {
			feedKind = immersiveFeedKind.User,
			targetUserId = v6,
			initialIndex = v7,
			initialMomentId = initialMomentId,
			onBack = v8,
			sessionSource = "profile",
			openMomentsFeedReport = v12,
			openMomentCommentReport = v13,
			openBlockUser = v14
		})
	})
end

return MomentsFeedPageImmersive
