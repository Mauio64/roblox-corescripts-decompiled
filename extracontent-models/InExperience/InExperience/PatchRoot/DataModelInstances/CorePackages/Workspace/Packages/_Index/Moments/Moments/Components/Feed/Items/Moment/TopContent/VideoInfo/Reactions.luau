local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local Foundation = require(parent.Foundation)
local MomentsCommon = require(parent.MomentsCommon)
require(parent.MomentsTypes)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsReactionCountOpensPostInsights = require(Moments.Flags.FFlagMomentsReactionCountOpensPostInsights)
local FFlagMomentsReactionCountAnalytics = require(Moments.Flags.FFlagMomentsReactionCountAnalytics)
local GetFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence

local Text = Foundation.Text
local View = Foundation.View
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local v

if FFlagMomentsUseSharedReactions then
	v = require(parent.Reactions.Reaction)
else
	v = MomentsCommon.Components.Reaction
end

local ReactionSize = MomentsCommon.Enums.ReactionSize
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource

local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local ReactionsSheet = require(Moments.Components.ReactionsSheet)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local getPostInsightsPageStore = require(Moments.Components.PostInsights.getPostInsightsPageStore)
local dismissPostInsightsCoachmark = require(Moments.Components.PostInsights.dismissPostInsightsCoachmark)
local FeedContext = require(Moments.Components.Feed.FeedContext)
local useFeedOptional = FeedContext.useFeedOptional

local function formatCount(p: number?) -- 1 equivalent call inferred from this helper
	if p == nil then
		return ""
	end

	if p >= 1000000 then
		return string.format("%.1fM", p / 1000000)
	end

	if p >= 1000 then
		return string.format("%.1fK", p / 1000)
	end

	return (tostring(p))
end

local function Reactions(p)
	local v2 = useTokens()
	local v3 = MomentContext.useMoment()

	local state, setState = React.useState(false)

	local v4 = useSignalBinding(v3.store.getReactionCount)

	local reactionCounts = useSignalState(v3.store.getIndividualReactionCounts)
	local animationRatio = v3.animationRatio

	local mapped = animationRatio:map(function(p2: number)
		return getColorStyleWithTransparency(v2.Color.Content.Emphasis, p2)
	end)

	local v5 = React.useCallback(function()
		setState(true)
	end, {})

	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	local moment = p.moment
	local v6

	if FFlagMomentsReactionCountOpensPostInsights then
		local v7 = useFeedOptional()

		local v8 = FFlagMomentsCreatorAnalytics

		if v8 then
			if moment == nil or moment.creatorId ~= getLocalUserId() or v7 == nil then
				v8 = false
			else
				v8 = v7.recommendationSource == RecommendationSource.Profile
			end
		end

		v6 = React.useCallback(function()
			if moment == nil then
				return
			end

			if GetFFlagMomentsCoachmarkPersistence() then
				dismissPostInsightsCoachmark()
			end

			getPostInsightsPageStore(false).open({ moment = moment, momentStore = v3.store })
		end, { moment or false, v3.store })

		if not v8 then
			v6 = nil
		end
	else
		v6 = nil
	end

	local v7

	if FFlagMomentsReactionCountAnalytics then
		v7 = React.useCallback(function()
			if moment == nil then
				return
			end

			local recommendationMetadata = moment.recommendationMetadata

			local momentId = moment.momentId
			local feedItemId

			if recommendationMetadata ~= nil then
				feedItemId = recommendationMetadata.feedItemId
			end

			local v8

			if recommendationMetadata ~= nil then
				v8 = recommendationMetadata.tracingId
			end

			local feedActionFields = makeFeedActionFields(momentId, feedItemId, v8, "reaction_count")

			if feedActionFields ~= nil then
				feedActionFields.isOwnMoment = tostring(moment.creatorId == getLocalUserId())
				fireAnalyticsEvent(EventNames.FeedReactionCountPressed, feedActionFields)
			end
		end, { moment or false })
	else
		v7 = nil
	end

	local onActivated

	if FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics then
		onActivated = React.useCallback(function()
			if v7 ~= nil then
				v7()
			end

			if v6 == nil then
				v5()
			else
				v6()
			end
		end, { v7 or false, v6 or false, v5 })
	end

	local children = {}

	for i = 1, math.min(3, #reactionCounts) do
		local v8 = reactionCounts[i]
		children["Reaction" .. i] = React.createElement(v, {
			LayoutOrder = i,
			reactionType = v8.reaction,
			size = ReactionSize.Small,
			imageStyle = mapped
		})
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local v8 = {
		LayoutOrder = p.LayoutOrder,
		tag = "row align-x-left align-y-center gap-small auto-xy",
		onActivated = 0,
		stateLayer = 0,
		Visible = 0
	}

	if not (FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics) then
		onActivated = v5
	end

	v8.onActivated = onActivated

	v8.stateLayer = { affordance = StateLayerAffordance.None }

	v8.Visible = v4:map(function(p2: number?): boolean
		return p2 ~= nil
	end)
	local v9 = {
		ReactionsLine = createElement2(View, v8, {
			Facepile = React.createElement(
				View,
				{ LayoutOrder = 1, tag = "row align-x-left align-y-center gap-xxsmall auto-xy" },
				children
			),
			Count = React.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-body-medium text-align-x-left text-align-y-center content-default",
				Text = v4:map(function(p2: number?)
					local v9 = formatCount(p2) -- inferred equivalent call
					return `{v9} reactions`
				end),
				textStyle = animationRatio:map(function(p2: number)
					return getColorStyleWithTransparency(v2.Color.Content.Default, p2)
				end)
			})
		}),
		Modal = 0
	}
	local modal

	if state then
		modal = React.createElement(ReactionsSheet, {
			reactionCounts = reactionCounts,
			onClose = onClose
		})
	end

	v9.Modal = modal
	return createElement(fragment, nil, v9)
end

return React.memo(Reactions)
