local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local Localization = require(parent.Localization)
local MomentsCommon = require(parent.MomentsCommon)
local MomentsTypes = require(parent.MomentsTypes)
local Promise = require(parent.Promise)
local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local UserProfile = require(parent.DataHydration.UserProfile)

local makeEngagementToastEventFields = require(Moments.Analytics.makeEngagementToastEventFields)
local GetNextToastCoordinator = require(Moments.Engagement.GetNextToastCoordinator)
local GetToastStore = require(Moments.Stores.GetToastStore)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local openEngagementToastTarget = require(Moments.Engagement.openEngagementToastTarget)
local selectEngagementToastCopy = require(Moments.Engagement.selectEngagementToastCopy)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)

local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local EventNames = MomentsCommon.Analytics.EventNames
local abbreviateCount = Localization.abbreviateCount
local useSignalState = SignalsReact.useSignalState

local FFlagMomentsEngagementDigestToast = require(Moments.Flags.FFlagMomentsEngagementDigestToast)
local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)
local FIntMomentsEngagementToastDisplaySeconds = require(Moments.Flags.FIntMomentsEngagementToastDisplaySeconds)

local v = { "comments", "reactionMilestone", "likes" }

if FFlagMomentsEngagementDigestToast then
	table.insert(v, "rollup")
end

local signal = Signals.createSignal(nil)

local v2 = {}

local v3 = nil

local function formatCount(p: number)
	return abbreviateCount(p, LocalizationService.RobloxLocaleId)
end

local function formatOrEmpty(p, p2: string?, args) -- 2 equivalent calls inferred from this helper
	if p == nil or p2 == nil then
		return ""
	end

	local success, result = pcall(p.Format, p, p2, args)
	return if success and type(result) == "string" then result else ""
end

local function defaultSchedule(duration: number, callback)
	local thread = task.delay(duration, callback)
	return function()
		pcall(task.cancel, thread)
	end
end

local function useWaitTimedOut(p, schedule): boolean
	local state, setState = React.useState(nil)
	React.useEffect(function()
		if p == nil then
			return nil
		end

		return schedule(2, function()
			setState(p)
		end)
	end, { p, schedule })
	return p ~= nil and state == p
end

local function useActorName(p)
	local v4

	if p == nil or p.kind ~= "comments" then
		v4 = nil
	else
		v4 = p.actorUserIds[1]
	end

	local v5 = useSignalState((React.useMemo(function()
		if v4 == nil then
			return signal
		end

		return UserProfile.getAndFetchUserNamesByUserIds({ (tostring(v4)) })
	end, { v4 })))

	if v4 == nil then
		return nil, true
	end

	local v6

	if v5 ~= nil then
		v6 = v5.namesByUserId[tostring(v4)]
	end

	local combinedName

	if v6 ~= nil then
		combinedName = v6.combinedName
	end

	local v7

	if combinedName == nil then
		if v5 == nil then
			v7 = false
		else
			v7 = v5.status ~= "NotReady"
		end
	else
		v7 = true
	end

	return combinedName, v7
end

local function useMomentThumbnail(p)
	local feedItemId

	if p == nil then
		feedItemId = nil
	else
		feedItemId = p.feedItemId
	end

	local state, setState = React.useState(nil)
	React.useEffect(function()
		if feedItemId == nil then
			return nil
		end

		local thumbnail = v2[feedItemId]

		if thumbnail ~= nil then
			setState({ feedItemId = feedItemId, thumbnail = thumbnail })
			return nil
		end

		local flag = true
		Promise.try(fetchMomentsByIds, { feedItemId }, ShareLinkTargetIdType.FeedItemId):andThen(function(p2)
			for _, moment in p2.moments do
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
		end):andThen(function(thumbnail2: string?)
			if thumbnail2 ~= nil then
				v2[feedItemId] = thumbnail2
			end

			if flag then
				setState({ feedItemId = feedItemId, thumbnail = thumbnail2 })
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

local function watchEntry(p: number, fn) -- 1 equivalent call inferred from this helper
	local toastStore = GetToastStore(false)
	local v4 = false
	return Signals.createEffect(function(p2)
		for _, v5 in toastStore.getToasts(p2) do
			if v5.id == p then
				return
			end
		end

		if not v4 then
			v4 = true
			fn()
		end
	end)
end

local function EngagementToastPresenter(p): nil
	local nextToastCoordinator = GetNextToastCoordinator(false)

	React.useEffect(function()
		return nextToastCoordinator.registerKinds(v)
	end, { nextToastCoordinator })

	local toast = useSignalState(nextToastCoordinator.getCurrentToast)
	local v4, v5 = useActorName(toast)
	local thumbnail, v6 = useMomentThumbnail(toast)
	local v7 = useWaitTimedOut(toast, p.schedule or defaultSchedule) or v5 and v6

	local displaySeconds = p.displaySeconds or FIntMomentsEngagementToastDisplaySeconds

	local v8 = React.useContext(Localization.LocalizationRoactContext)

	React.useEffect(function()
		if toast == nil or not v7 or v3 ~= nil and v3.toast == toast then
			return
		end

		local v9 = selectEngagementToastCopy(toast, v4, formatCount)
		local title

		if v9 == nil then
			title = ""
		else
			title = formatOrEmpty(v8, v9.titleKey, v9.args) -- inferred equivalent call
		end

		local text

		if v9 == nil then
			text = ""
		else
			text = formatOrEmpty(v8, v9.textKey, v9.args) -- inferred equivalent call
		end

		if title == "" or text == "" then
			nextToastCoordinator.toastClosed()
			return
		end

		local toastStore = GetToastStore(false)
		local v10

		if FFlagMomentsEngagementToastAnalytics then
			v10 = makeEngagementToastEventFields(toast, nextToastCoordinator.getCurrentToastTrigger())
		else
			v10 = nil
		end

		local v11 = nil
		local v12 = nil
		local triggerToast = toastStore.triggerToast
		local v13 = {
			title = title,
			text = text,
			thumbnail = thumbnail,
			placement = "belowHeader",
			duration = not (displaySeconds > 0) and 7 or displaySeconds,
			actions = 0
		}

		local v14 = v8
		local text2

		if v14 == nil then
			text2 = ""
		else
			local success, result = pcall(v14.Format, v14, "CommonUI.Messages.Action.Dismiss", nil)
			text2 = (not success or type(result) ~= "string") and "" or result
		end

		local v15 = {
			text = text2,
			onActivated = function()
				if FFlagMomentsEngagementToastAnalytics then
					v11 = "button"
				end

				toastStore.dismissToast(v12)
			end
		}

		local v16 = v8
		local text3

		if v16 == nil then
			text3 = ""
		else
			local success, result = pcall(v16.Format, v16, "Feature.Moments.Action.View", nil)
			text3 = (not success or type(result) ~= "string") and "" or result
		end

		v13.actions = {
			v15,
			{
				text = text3,
				onActivated = function()
					if FFlagMomentsEngagementToastAnalytics then
						v11 = "tap"
					end

					if FFlagMomentsEngagementToastAnalytics and v10 ~= nil then
						MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastTapped, v10)
					end

					openEngagementToastTarget(toast)
					toastStore.dismissToast(v12)
				end
			}
		}
		v12 = triggerToast(v13)

		local v17 = {
			toast = toast,
			stopWatching = function() end
		}
		v3 = v17
		local function fn()
			if v3 == v17 then
				v3 = nil
			end

			if FFlagMomentsEngagementToastAnalytics and v10 ~= nil and v11 ~= "tap" then
				local clone = table.clone(v10)
				clone.dismissMethod = v11 == "button" and "button" or "noAction"
				MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastDismissed, clone)
			end

			nextToastCoordinator.toastClosed()
		end

		v17.stopWatching = watchEntry(v12, fn) -- inferred equivalent call

		if FFlagMomentsEngagementToastAnalytics and v10 ~= nil then
			MomentsCommon.Analytics.fireAnalyticsEvent(EventNames.MomentEngagementToastShown, v10)
			MomentsCommon.Analytics.reportMomentsEngagementToastShown(toast.kind)
		end
	end, { nextToastCoordinator, v8, toast, v7, v4, thumbnail, displaySeconds })

	return nil
end

return EngagementToastPresenter
