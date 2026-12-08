local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local MomentsTypes = require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Promise")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
local UserProfile = require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/UserProfile")

local makeEngagementToastEventFields = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/makeEngagementToastEventFields")
local GetNextToastCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/GetNextToastCoordinator")
local GetToastStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore")
local fetchMomentsByIds = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/fetchMomentsByIds")
local openEngagementToastTarget = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/openEngagementToastTarget")
local selectEngagementToastCopy = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Engagement/selectEngagementToastCopy")
local shouldShowMomentInFeed = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsStore/shouldShowMomentInFeed")

local shareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local eventNames = MomentsCommon.Analytics.EventNames
local abbreviateCount = Localization.abbreviateCount
local useSignalState = SignalsReact.useSignalState

local FFlagMomentsEngagementDigestToast = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementDigestToast")
local FFlagMomentsEngagementToastAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToastAnalytics")
local FIntMomentsEngagementToastDisplaySeconds = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FIntMomentsEngagementToastDisplaySeconds")

local v5 = { "comments", "reactionMilestone", "likes" }

if FFlagMomentsEngagementDigestToast then
	table.insert(v5, "rollup")
end

local signal = Signals.createSignal(nil)

local v6 = {}

local v7 = nil

local function formatCount(p2)
	return abbreviateCount(p2, LocalizationService.RobloxLocaleId)
end

local function formatOrEmpty(p2, p3, p4)
	if p2 == nil or p3 == nil then
		return ""
	end

	local success, result = pcall(p2.Format, p2, p3, p4)

	if success and type(result) == "string" then
		return result
	end

	return ""
end

local function defaultSchedule(duration, callback)
	local thread = task.delay(duration, callback)
	return function()
		pcall(task.cancel, thread)
	end
end

local function useWaitTimedOut(p2, schedule): boolean
	local state, setState = React.useState(nil)
	React.useEffect(function()
		if p2 == nil then
			return nil
		end

		return schedule(2, function()
			setState(p2)
		end)
	end, { p2, schedule })
	return p2 ~= nil and state == p2
end

local function useActorName(p2)
	local v8 = if not (p2 == nil or p2.kind ~= "comments") then p2.actorUserIds[1] else nil
	local v10 = useSignalState((React.useMemo(function()
		if v8 == nil then
			return signal
		end

		return UserProfile.getAndFetchUserNamesByUserIds({ (tostring(v8)) })
	end, { v8 })))

	if v8 == nil then
		return nil, true
	end

	local v11 = if v10 ~= nil then v10.namesByUserId[tostring(v8)] else nil
	local combinedName = if v11 ~= nil then v11.combinedName else nil
	local v12 = not (combinedName == nil) or not (v10 == nil) and v10.status ~= "NotReady"
	return combinedName, v12
end

local function useMomentThumbnail(p2)
	local feedItemId = if p2 ~= nil then p2.feedItemId else nil
	local state, setState = React.useState(nil)
	React.useEffect(function()
		if feedItemId == nil then
			return nil
		end

		local v8 = v6[feedItemId]

		if v8 ~= nil then
			setState({ feedItemId = feedItemId, thumbnail = v8 })
			return nil
		end

		local flag = true
		Promise.try(fetchMomentsByIds, { feedItemId }, shareLinkTargetIdType.FeedItemId):andThen(function(p3)
			for k, moment in p3.moments do
				if not (moment.momentId == feedItemId or moment.recommendationMetadata.feedItemId == feedItemId) then
					continue
				end

				if not shouldShowMomentInFeed(moment) then
					return nil
				end

				if moment.metadata.captureType == Enum.CaptureType.Screenshot and moment.assetId > 0 then
					local formatted = `rbxthumb://type=Asset&id={moment.assetId}&w=150&h=150`

					local assetAccessContext = moment.metadata.assetAccessContext

					if assetAccessContext == nil or assetAccessContext == "" then
						return formatted
					end

					return `{formatted}&accessContext={HttpService:UrlEncode(assetAccessContext)}`
				else
					local universeId = moment.metadata.universeId

					if universeId == nil or not (universeId > 0) then
						return nil
					end

					return `rbxthumb://type=GameIcon&id={universeId}&w=150&h=150`
				end
			end

			return nil
		end):catch(function(): nil
			return nil
		end):andThen(function(p3)
			if p3 ~= nil then
				v6[feedItemId] = p3
			end

			if flag then
				setState({ feedItemId = feedItemId, thumbnail = p3 })
			end
		end)
		return function()
			flag = false
		end
	end, { feedItemId })

	if feedItemId == nil then
		return nil, true
	end

	if state == nil or state.feedItemId ~= feedItemId then
		return nil, false
	end

	return state.thumbnail, true
end

local function watchEntry(p2, callback)
	local v8 = GetToastStore(false)
	local v9 = false
	return Signals.createEffect(function(p3)
		for k, v10 in v8.getToasts(p3) do
			if v10.id == p2 then
				return
			end
		end

		if not v9 then
			v9 = true
			callback()
		end
	end)
end

local function EngagementToastPresenter(p2): nil
	local v8 = GetNextToastCoordinator(false)

	React.useEffect(function()
		return v8.registerKinds(v5)
	end, { v8 })

	local v9 = useSignalState(v8.getCurrentToast)
	local v10, v11 = useActorName(v9)
	local v12, v13 = useMomentThumbnail(v9)
	local v14 = useWaitTimedOut(v9, p2.schedule or defaultSchedule) or v11 and v13

	local displaySeconds = p2.displaySeconds or FIntMomentsEngagementToastDisplaySeconds

	local v15 = React.useContext(Localization.LocalizationRoactContext)

	React.useEffect(function()
		if v9 == nil or not v14 or v7 ~= nil and v7.toast == v9 then
			return
		end

		local v16 = selectEngagementToastCopy(v9, v10, formatCount)
		local v17

		if v16 == nil then
			v17 = ""
		else
			local v18 = v15
			local titleKey = v16.titleKey
			local args = v16.args

			if v18 == nil or titleKey == nil then
				v17 = ""
			else
				local success, result = pcall(v18.Format, v18, titleKey, args)
				v17 = (not success or type(result) ~= "string") and "" or result
			end
		end

		local v18

		if v16 == nil then
			v18 = ""
		else
			local v19 = v15
			local textKey = v16.textKey
			local args = v16.args

			if v19 == nil or textKey == nil then
				v18 = ""
			else
				local success, result = pcall(v19.Format, v19, textKey, args)
				v18 = (not success or type(result) ~= "string") and "" or result
			end
		end

		if v17 == "" or v18 == "" then
			v8.toastClosed()
			return
		end

		local v19 = GetToastStore(false)

		local v20 = if FFlagMomentsEngagementToastAnalytics then makeEngagementToastEventFields(v9, v8.getCurrentToastTrigger()) else nil

		local v21 = nil
		local v22 = nil
		local triggerToast = v19.triggerToast
		local v23 = {
			title = v17,
			text = v18,
			thumbnail = v12,
			placement = "belowHeader",
			duration = not (displaySeconds > 0) and 7 or displaySeconds,
			actions = 0
		}

		local v26 = v15
		local v27

		if v26 == nil then
			v27 = ""
		else
			local success, result = pcall(v26.Format, v26, "CommonUI.Messages.Action.Dismiss", nil)
			v27 = (not success or type(result) ~= "string") and "" or result
		end

		local v25 = {
			text = v27,
			onActivated = function()
				if FFlagMomentsEngagementToastAnalytics then
					v21 = "button"
				end

				v19.dismissToast(v22)
			end
		}

		local v29 = v15
		local v30

		if v29 == nil then
			v30 = ""
		else
			local success, result = pcall(v29.Format, v29, "Feature.Moments.Action.View", nil)
			v30 = (not success or type(result) ~= "string") and "" or result
		end

		v23.actions = {
			v25,
			{
				text = v30,
				onActivated = function()
					if FFlagMomentsEngagementToastAnalytics then
						v21 = "tap"
					end

					if FFlagMomentsEngagementToastAnalytics and v20 ~= nil then
						MomentsCommon.Analytics.fireAnalyticsEvent(eventNames.MomentEngagementToastTapped, v20)
					end

					openEngagementToastTarget(v9)
					v19.dismissToast(v22)
				end
			}
		}
		v22 = triggerToast(v23)

		local v31 = {
			toast = v9,
			stopWatching = function() end
		}
		v7 = v31
		local v32 = v22
		local function fn()
			if v7 == v31 then
				v7 = nil
			end

			if FFlagMomentsEngagementToastAnalytics and v20 ~= nil and v21 ~= "tap" then
				local clone = table.clone(v20)
				clone.dismissMethod = v21 == "button" and "button" or "noAction"
				MomentsCommon.Analytics.fireAnalyticsEvent(eventNames.MomentEngagementToastDismissed, clone)
			end

			v8.toastClosed()
		end

		local v33 = GetToastStore(false)
		local v34 = false
		v31.stopWatching = Signals.createEffect(function(p3)
			for k, v35 in v33.getToasts(p3) do
				if v35.id == v32 then
					return
				end
			end

			if not v34 then
				v34 = true
				fn()
			end
		end)

		if FFlagMomentsEngagementToastAnalytics and v20 ~= nil then
			MomentsCommon.Analytics.fireAnalyticsEvent(eventNames.MomentEngagementToastShown, v20)
			MomentsCommon.Analytics.reportMomentsEngagementToastShown(v9.kind)
		end
	end, { v8, v15, v9, v14, v10, v12, displaySeconds })

	return nil
end

return EngagementToastPresenter
