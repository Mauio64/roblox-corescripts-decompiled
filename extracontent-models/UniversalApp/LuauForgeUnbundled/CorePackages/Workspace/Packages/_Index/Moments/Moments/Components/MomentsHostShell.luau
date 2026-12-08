local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")

local MomentsSessionContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/MomentsSessionContext")
local MomentsHostContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/MomentsHostContext")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/createMomentsStore")
local experienceDetailsSheet = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/ExperienceDetailsSheet").ExperienceDetailsSheet
local getExperienceDetailsSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/ExperienceDetailsSheet/Sheet/getExperienceDetailsSheetStore")
local ToastOverlay = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/ToastOverlay")

local function getPostStatusCardContainer()
	return require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostFeedback/PostStatusCard/PostStatusCardContainer")
end

local useIsTopMomentsShell = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useIsTopMomentsShell")
local fFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagMomentsOverlaysInTopShellOnly = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsOverlaysInTopShellOnly")
local FFlagMomentsToastOverlayAboveSheets = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsToastOverlayAboveSheets")
local fFlagMomentsComments = SharedFlags.FFlagMomentsComments
local fFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local fFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local fFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local v5 = if fFlagMomentsComments then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/Sheet") else nil
local FFlagMomentsCreatorAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorAnalytics")
local v6 = if FFlagMomentsCreatorAnalytics then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights") else nil
local FFlagMomentsEngagementToasts = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToasts")

local v7 = if FFlagMomentsEngagementToasts then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/activitySubscription") else nil

local v8 = if FFlagMomentsEngagementToasts then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/GetNextToastCoordinator") else nil

local v9 = if FFlagMomentsEngagementToasts then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/EngagementToastPresenter") else nil

local function closeSheets(p2)
	getExperienceDetailsSheetStore(false).close()

	if v5 ~= nil then
		local commentsSheetStore = v5.getCommentsSheetStore(false)

		if commentsSheetStore.getIsOpen(false) then
			commentsSheetStore.close(p2 == "popped" and "unmounted" or "navigation_hidden")
		end
	end

	if v6 ~= nil then
		v6.getPostInsightsPageStore(false).close()
	end
end

local function ignoreTopShellChange(p2) end

local function MomentsHostShell(props)
	local v10

	if FFlagMomentsOverlaysInTopShellOnly or fFlagProfileRenderAvatarMoments or FFlagMomentsToastOverlayAboveSheets then
		local v12 = if FFlagMomentsOverlaysInTopShellOnly then closeSheets else ignoreTopShellChange
		v10 = useIsTopMomentsShell(v12)
	else
		v10 = true
	end

	local useMemo = React.useMemo
	local function fn()
		local v11 = {
			isTopShell = if fFlagProfileRenderAvatarMoments then v10 else nil,
			openProfile = props.openProfile,
			openOwnMoments = props.openOwnMoments,
			openAvatarMomentsCreation = 0,
			openMomentsFeedReport = 0,
			openAvatarLookTryOn = 0,
			openMomentCommentReport = 0,
			openBlockUser = 0
		}

		local v13 = if fFlagMomentsCreateAvatarPosts then props.openAvatarMomentsCreation else nil
		v11.openAvatarMomentsCreation = v13

		v11.openMomentsFeedReport = props.openMomentsFeedReport
		local v14 = if fFlagMomentsAvatarLookTryOn then props.openAvatarLookTryOn else nil
		v11.openAvatarLookTryOn = v14
		v11.openMomentCommentReport = props.openMomentCommentReport
		v11.openBlockUser = props.openBlockUser
		return v11
	end

	local v12 = if fFlagProfileRenderAvatarMoments then v10 else nil
	local openProfile = props.openProfile
	local openOwnMoments = props.openOwnMoments
	local openAvatarMomentsCreation = if fFlagMomentsCreateAvatarPosts then props.openAvatarMomentsCreation else nil
	local openMomentsFeedReport = props.openMomentsFeedReport
	local openMomentCommentReport = props.openMomentCommentReport
	local openBlockUser = props.openBlockUser
	local v13 = if fFlagMomentsAvatarLookTryOn then props.openAvatarLookTryOn else nil
	local v14 = useMemo(fn, {
		v12,
		openProfile,
		openOwnMoments,
		openAvatarMomentsCreation,
		openMomentsFeedReport,
		openMomentCommentReport,
		openBlockUser,
		v13
	})

	if FFlagMomentsEngagementToasts and v7 ~= nil and v8 ~= nil then
		local subscribe = v7.subscribe
		local v15 = v8

		React.useEffect(function()
			local v16 = v15(false)
			subscribe({
				onActivityPing = v16.ping,
				onReconnected = function()
					v16.request("live")
				end
			})
		end, {})
	end

	local v15 = not FFlagMomentsOverlaysInTopShellOnly or v10

	local createElement = React.createElement
	local provider = MomentsSessionContext.MomentsSessionContext.Provider
	local v16 = { value = props.sessionStore }

	local createElement2 = React.createElement
	local provider2 = MomentsHostContext.MomentsHostContext.Provider

	local createElement3 = React.createElement
	local fragment = React.Fragment

	local children = props.children
	local v21 = if v15 then React.createElement(experienceDetailsSheet) else nil
	local v22

	if fFlagMomentsComments and v5 ~= nil and v15 then
		v22 = React.createElement(v5.CommentsSheetContainer)
	end

	local v23

	if FFlagMomentsCreatorAnalytics and v6 ~= nil and v15 then
		v23 = React.createElement(v6.PostInsightsPageContainer)
	end

	local v24

	if fFlagMomentsPostFeedback and v15 then
		v24 = React.createElement(getPostStatusCardContainer())
	end

	local v25

	if v15 then
		v25 = React.createElement(ToastOverlay, FFlagMomentsToastOverlayAboveSheets and { isTopShell = v10 } or nil)
	end

	local v26 = if FFlagMomentsEngagementToasts and v9 ~= nil and v15 then React.createElement(v9) else nil
	return createElement(provider, v16, {
		Host = createElement2(provider2, { value = v14 }, {
			Content = createElement3(fragment, nil, children, v21, v22, v23, v24, v25, v26)
		})
	})
end

return MomentsHostShell
