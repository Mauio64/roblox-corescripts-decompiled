local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local FFlagMomentsUseSharedReactions = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsUseSharedReactions")
local FFlagMomentsCreatorAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCreatorAnalytics")
local FFlagMomentsReactionCountOpensPostInsights = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsReactionCountOpensPostInsights")
local FFlagMomentsReactionCountAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsReactionCountAnalytics")
local getFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence

local text = Foundation.Text
local view = Foundation.View
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState

local v5 = if FFlagMomentsUseSharedReactions then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Reactions/Reaction") else MomentsCommon.Components.Reaction
local reactionSize = MomentsCommon.Enums.ReactionSize
local eventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local recommendationSource = MomentsCommon.Analytics.RecommendationSource

local MomentContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentContext")
local ReactionsSheet = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/ReactionsSheet")
local getColorStyleWithTransparency = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/getColorStyleWithTransparency")
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/getLocalUserId")
local makeFeedActionFields = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/makeFeedActionFields")
local getPostInsightsPageStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/getPostInsightsPageStore")
local dismissPostInsightsCoachmark = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/PostInsights/dismissPostInsightsCoachmark")
local useFeedOptional = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedContext").useFeedOptional

local function formatCount(p2)
	if p2 == nil then
		return ""
	end

	if p2 >= 1000000 then
		return string.format("%.1fM", p2 / 1000000)
	end

	if p2 >= 1000 then
		return string.format("%.1fK", p2 / 1000)
	end

	return (tostring(p2))
end

local function Reactions(p2)
	local v6 = useTokens()
	local v7 = MomentContext.useMoment()

	local state, setState = React.useState(false)

	local v8 = useSignalBinding(v7.store.getReactionCount)

	local v9 = useSignalState(v7.store.getIndividualReactionCounts)
	local animationRatio = v7.animationRatio

	local mapped = animationRatio:map(function(p3)
		return getColorStyleWithTransparency(v6.Color.Content.Emphasis, p3)
	end)

	local v10 = React.useCallback(function()
		setState(true)
	end, {})

	local v11 = React.useCallback(function()
		setState(false)
	end, {})

	local moment = p2.moment
	local v12

	if FFlagMomentsReactionCountOpensPostInsights then
		local v13 = useFeedOptional()

		local v14 = FFlagMomentsCreatorAnalytics

		if v14 then
			if moment == nil or moment.creatorId ~= getLocalUserId() or v13 == nil then
				v14 = false
			else
				v14 = v13.recommendationSource == recommendationSource.Profile
			end
		end

		v12 = React.useCallback(function()
			if moment == nil then
				return
			end

			if getFFlagMomentsCoachmarkPersistence() then
				dismissPostInsightsCoachmark()
			end

			getPostInsightsPageStore(false).open({ moment = moment, momentStore = v7.store })
		end, { moment or false, v7.store })

		if not v14 then
			v12 = nil
		end
	else
		v12 = nil
	end

	local v13

	if FFlagMomentsReactionCountAnalytics then
		v13 = React.useCallback(function()
			if moment == nil then
				return
			end

			local recommendationMetadata = moment.recommendationMetadata

			local momentId = moment.momentId
			local feedItemId = if recommendationMetadata ~= nil then recommendationMetadata.feedItemId else nil
			local v15 = if recommendationMetadata ~= nil then recommendationMetadata.tracingId else nil
			local v16 = makeFeedActionFields(momentId, feedItemId, v15, "reaction_count")

			if v16 ~= nil then
				v16.isOwnMoment = tostring(moment.creatorId == getLocalUserId())
				fireAnalyticsEvent(eventNames.FeedReactionCountPressed, v16)
			end
		end, { moment or false })
	else
		v13 = nil
	end

	local v14

	if FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics then
		v14 = React.useCallback(function()
			if v13 ~= nil then
				v13()
			end

			if v12 == nil then
				v10()
			else
				v12()
			end
		end, { v13 or false, v12 or false, v10 })
	end

	local children = {}

	for i = 1, math.min(3, #v9) do
		local v15 = v9[i]
		children["Reaction" .. i] = React.createElement(v5, {
			LayoutOrder = i,
			reactionType = v15.reaction,
			size = reactionSize.Small,
			imageStyle = mapped
		})
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local v18 = {
		LayoutOrder = p2.LayoutOrder,
		tag = "row align-x-left align-y-center gap-small auto-xy",
		onActivated = 0,
		stateLayer = 0,
		Visible = 0
	}

	if not (FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics) then
		v14 = v10
	end

	v18.onActivated = v14

	v18.stateLayer = { affordance = stateLayerAffordance.None }

	v18.Visible = v8:map(function(p3): boolean
		return p3 ~= nil
	end)
	local v16 = {
		ReactionsLine = createElement2(view, v18, {
			Facepile = React.createElement(
				view,
				{
					LayoutOrder = 1,
					tag = "row align-x-left align-y-center gap-xxsmall auto-xy"
				},
				children
			),
			Count = React.createElement(text, {
				LayoutOrder = 2,
				tag = "auto-xy text-body-medium text-align-x-left text-align-y-center content-default",
				Text = v8:map(function(p3)
					local v20

					if p3 == nil then
						v20 = ""
					elseif p3 >= 1000000 then
						v20 = string.format("%.1fM", p3 / 1000000)
					else
						v20 = if p3 >= 1000 then string.format("%.1fK", p3 / 1000) else tostring(p3)
					end

					return `{v20} reactions`
				end),
				textStyle = animationRatio:map(function(p3)
					return getColorStyleWithTransparency(v6.Color.Content.Default, p3)
				end)
			})
		}),
		Modal = 0
	}

	local v19 = if state then React.createElement(ReactionsSheet, {
		reactionCounts = v9,
		onClose = v11
	}) else nil
	v16.Modal = v19
	return createElement(fragment, nil, v16)
end

return React.memo(Reactions)
