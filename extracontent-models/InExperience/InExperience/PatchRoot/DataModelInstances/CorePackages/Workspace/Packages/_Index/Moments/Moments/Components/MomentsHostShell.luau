local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)

local MomentsSessionContext = require(Moments.Stores.GetMomentsStore.MomentsSessionContext)
local MomentsHostContext = require(Moments.MomentsHostContext)
require(Moments.Stores.GetMomentsStore.createMomentsStore)
local ExperienceDetailsSheet = require(Moments.ExperienceDetailsSheet)
local experienceDetailsSheet = ExperienceDetailsSheet.ExperienceDetailsSheet
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local ToastOverlay = require(Moments.Components.ToastOverlay)

local function getPostStatusCardContainer()
	return require(Moments.Components.PostFeedback.PostStatusCard.PostStatusCardContainer)
end

local useIsTopMomentsShell = require(Moments.Hooks.useIsTopMomentsShell)
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagMomentsOverlaysInTopShellOnly = require(Moments.Flags.FFlagMomentsOverlaysInTopShellOnly)
local FFlagMomentsToastOverlayAboveSheets = require(Moments.Flags.FFlagMomentsToastOverlayAboveSheets)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local Sheet

if FFlagMomentsComments then
	Sheet = require(Moments.Components.Comments.Sheet)
else
	Sheet = nil
end

local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local PostInsights

if FFlagMomentsCreatorAnalytics then
	PostInsights = require(Moments.Components.PostInsights)
else
	PostInsights = nil
end

local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local activitySubscription

if FFlagMomentsEngagementToasts then
	activitySubscription = require(Moments.Engagement.activitySubscription)
else
	activitySubscription = nil
end

local GetNextToastCoordinator

if FFlagMomentsEngagementToasts then
	GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)
else
	GetNextToastCoordinator = nil
end

local EngagementToastPresenter

if FFlagMomentsEngagementToasts then
	EngagementToastPresenter = require(Moments.Engagement.EngagementToastPresenter)
else
	EngagementToastPresenter = nil
end

local function closeSheets(p)
	getExperienceDetailsSheetStore(false).close()

	if Sheet ~= nil then
		local commentsSheetStore = Sheet.getCommentsSheetStore(false)

		if commentsSheetStore.getIsOpen(false) then
			commentsSheetStore.close(p == "popped" and "unmounted" or "navigation_hidden")
		end
	end

	if PostInsights ~= nil then
		PostInsights.getPostInsightsPageStore(false).close()
	end
end

local function ignoreTopShellChange(_) end

local function MomentsHostShell(props)
	local isTopShell

	if FFlagMomentsOverlaysInTopShellOnly or FFlagProfileRenderAvatarMoments or FFlagMomentsToastOverlayAboveSheets then
		local v

		if FFlagMomentsOverlaysInTopShellOnly then
			v = closeSheets
		else
			v = ignoreTopShellChange
		end

		isTopShell = useIsTopMomentsShell(v)
	else
		isTopShell = true
	end

	local useMemo = React.useMemo
	local function fn()
		local isTopShell2

		if FFlagProfileRenderAvatarMoments then
			isTopShell2 = isTopShell
		end

		local v = {
			isTopShell = isTopShell2,
			openProfile = props.openProfile,
			openOwnMoments = props.openOwnMoments,
			openAvatarMomentsCreation = 0,
			openMomentsFeedReport = 0,
			openAvatarLookTryOn = 0,
			openMomentCommentReport = 0,
			openBlockUser = 0
		}
		local openAvatarMomentsCreation

		if FFlagMomentsCreateAvatarPosts then
			openAvatarMomentsCreation = props.openAvatarMomentsCreation
		end

		v.openAvatarMomentsCreation = openAvatarMomentsCreation

		v.openMomentsFeedReport = props.openMomentsFeedReport
		local openAvatarLookTryOn

		if FFlagMomentsAvatarLookTryOn then
			openAvatarLookTryOn = props.openAvatarLookTryOn
		end

		v.openAvatarLookTryOn = openAvatarLookTryOn
		v.openMomentCommentReport = props.openMomentCommentReport
		v.openBlockUser = props.openBlockUser
		return v
	end

	local v

	if FFlagProfileRenderAvatarMoments then
		v = isTopShell
	end

	local openProfile = props.openProfile
	local openOwnMoments = props.openOwnMoments
	local openAvatarMomentsCreation

	if FFlagMomentsCreateAvatarPosts then
		openAvatarMomentsCreation = props.openAvatarMomentsCreation
	end

	local openMomentsFeedReport = props.openMomentsFeedReport
	local openMomentCommentReport = props.openMomentCommentReport
	local openBlockUser = props.openBlockUser
	local v2

	if FFlagMomentsAvatarLookTryOn then
		v2 = props.openAvatarLookTryOn
	end

	local v3 = useMemo(fn, {
		v,
		openProfile,
		openOwnMoments,
		openAvatarMomentsCreation,
		openMomentsFeedReport,
		openMomentCommentReport,
		openBlockUser,
		v2
	})

	if FFlagMomentsEngagementToasts and activitySubscription ~= nil and GetNextToastCoordinator ~= nil then
		local subscribe = activitySubscription.subscribe
		local v4 = GetNextToastCoordinator

		React.useEffect(function()
			local v5 = v4(false)
			subscribe({
				onActivityPing = v5.ping,
				onReconnected = function()
					v5.request("live")
				end
			})
		end, {})
	end

	local v4 = not FFlagMomentsOverlaysInTopShellOnly or isTopShell

	local createElement = React.createElement
	local provider = MomentsSessionContext.MomentsSessionContext.Provider
	local v5 = { value = props.sessionStore }

	local createElement2 = React.createElement
	local provider2 = MomentsHostContext.MomentsHostContext.Provider

	local createElement3 = React.createElement
	local fragment = React.Fragment

	local children = props.children
	local v6

	if v4 then
		v6 = React.createElement(experienceDetailsSheet)
	end

	local v7

	if FFlagMomentsComments and Sheet ~= nil and v4 then
		v7 = React.createElement(Sheet.CommentsSheetContainer)
	end

	local v8

	if FFlagMomentsCreatorAnalytics and PostInsights ~= nil and v4 then
		v8 = React.createElement(PostInsights.PostInsightsPageContainer)
	end

	local v9

	if FFlagMomentsPostFeedback and v4 then
		v9 = React.createElement(getPostStatusCardContainer())
	end

	local v10

	if v4 then
		v10 = React.createElement(
			ToastOverlay,
			FFlagMomentsToastOverlayAboveSheets and { isTopShell = isTopShell } or nil
		)
	end

	local v11

	if FFlagMomentsEngagementToasts and EngagementToastPresenter ~= nil and v4 then
		v11 = React.createElement(EngagementToastPresenter)
	end

	return createElement(provider, v5, {
		Host = createElement2(provider2, { value = v3 }, {
			Content = createElement3(fragment, nil, children, v6, v7, v8, v9, v10, v11)
		})
	})
end

return MomentsHostShell
