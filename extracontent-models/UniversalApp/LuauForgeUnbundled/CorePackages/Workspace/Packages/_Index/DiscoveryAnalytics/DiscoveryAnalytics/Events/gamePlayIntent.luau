local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local TelemetryService = game:GetService("TelemetryService")

local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/Cryo")
local getPlatformTarget = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/Analytics").getPlatformTarget
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/t")
local discoveryEventErrorLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/DiscoveryUtils").DiscoveryEventErrorLogger

local fFlagLuaAppGamePlayIntentEventMobileAdsId = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagLuaAppGamePlayIntentEventMobileAdsId
local fFlagTraversalHistoryDiscoveryTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagTraversalHistoryDiscoveryTelemetry

local fFlagLuaAppMigrateGameEventsTelemetryService = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagLuaAppMigrateGameEventsTelemetryService

local fFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local fFlagLuaAppContinueSortInstantPlay = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagLuaAppContinueSortInstantPlay

local fFlagEnableExperienceInviteCardJoinAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagEnableExperienceInviteCardJoinAnalytics

local defineFastInt = game:DefineFastInt("LuaAppGamePlayIntentEventThrottlingHundredthsPercent", 10000)

local defineFastInt2 = game:DefineFastInt("LuaAppGamePlayIntentShadowThrottlingHundredthsPercent", 10000)

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Constants")

local v5 = fFlagLuaAppMigrateGameEventsTelemetryService and {
	eventName = "gamePlayIntent",
	backends = { "EventIngest" },
	throttlingPercentage = defineFastInt,
	lastUpdated = { 26, 2, 4 },
	description = "Fires when the user clicks on a Play Button"
} or nil

local v6 = fFlagLuaAppGameEventsTelemetryServiceShadowTraffic and {
	eventName = "gamePlayIntentShadow",
	backends = { "EventIngest" },
	throttlingPercentage = defineFastInt2,
	lastUpdated = { 26, 3, 4 },
	description = "Shadow traffic for gamePlayIntent event recovery percentage"
} or nil

local strictInterface = t.strictInterface({
	placeId = t.union(t.string, t.number),
	rootPlaceId = t.union(t.number, t.string),
	referralSource = t.optional(t.string),
	sortIndex = t.optional(t.string),
	sortEntryIndex = t.optional(t.string),
	gameSetTypeId = t.optional(t.string),
	gameSetTargetId = t.optional(t.number),
	linkId = t.optional(t.union(t.string, t.number)),
	linkType = t.optional(t.string),
	linkStatus = t.optional(t.string),
	conversationId = t.optional(t.union(t.number, t.string)),
	joinAttemptId = t.optional(t.string),
	uid = t.optional(t.string),
	launchData = t.optional(t.string),
	pageName = t.optional(t.string)
})

local strictInterface2 = t.strictInterface({
	placeId = t.union(t.string, t.number),
	rootPlaceId = t.union(t.number, t.string),
	referralSource = t.optional(t.string),
	universeId = t.string,
	launchData = t.optional(t.string),
	tileType = t.optional(t.string),
	nativeAdData = t.optional(t.string),
	pageName = t.optional(t.string),
	actionType = t.optional(t.string)
})

local strictInterface3 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	universeId = t.string,
	referralSource = t.optional(t.string),
	sortIndex = t.string,
	sortEntryIndex = t.string,
	gameSetTypeId = t.optional(t.string),
	gameSetTargetId = t.optional(t.number),
	appliedFilters = t.optional(t.string),
	topicDataPosition = t.optional(t.number),
	nativeAdData = t.optional(t.string),
	pageName = t.optional(t.string),
	positionInRow = t.optional(t.number),
	rowNumber = t.optional(t.number),
	feedRowNumber = t.optional(t.number),
	heroUnitId = t.optional(t.string),
	loadSource = t.optional(t.string),
	launchData = t.optional(t.string),
	sortSubId = t.optional(t.string),
	tileType = t.string,
	analyticsData = t.optional(t.table),
	actionType = t.optional(t.string)
})

local strictInterface4 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	universeId = t.string,
	sortEntryIndex = t.string,
	gameSetTypeId = t.string,
	sortIndex = t.string,
	rowOnPage = t.optional(t.number),
	topicDataPosition = t.optional(t.number),
	nativeAdData = t.optional(t.string),
	pageName = t.optional(t.string),
	launchData = t.optional(t.string),
	tileType = t.string,
	positionInRow = t.optional(t.number),
	rowNumber = t.optional(t.number),
	feedRowNumber = t.optional(t.number),
	actionType = t.optional(t.string)
})

local strictInterface5 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	joinAttemptId = t.optional(t.string),
	friendId = t.string,
	pageName = t.optional(t.string)
})

local strictInterface6 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	joinAttemptId = t.optional(t.string),
	friendId = t.string,
	pageName = t.optional(t.string)
})

local strictInterface7 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	joinAttemptId = t.optional(t.string),
	conversationId = t.optional(t.string),
	pageName = t.optional(t.string)
})
local v7

if fFlagEnableExperienceInviteCardJoinAnalytics then
	v7 = t.strictInterface({
		placeId = t.string,
		rootPlaceId = t.number,
		universeId = t.string,
		joinAttemptId = t.optional(t.string),
		conversationId = t.optional(t.string)
	})
end

local strictInterface8 = t.strictInterface({
	placeId = t.union(t.string, t.number),
	rootPlaceId = t.union(t.number, t.string),
	linkId = t.string,
	linkType = t.string,
	linkStatus = t.string,
	joinAttemptId = t.optional(t.string),
	pageName = t.optional(t.string)
})

local strictInterface9 = t.strictInterface({
	friendId = t.string,
	pageName = t.string,
	placeId = t.optional(t.string),
	rootPlaceId = t.optional(t.string),
	joinAttemptId = t.string
})

local strictInterface10 = t.strictInterface({
	placeId = t.string,
	rootPlaceId = t.number,
	universeId = t.string,
	referralSource = t.string,
	sortIndex = t.string,
	sortEntryIndex = t.string,
	gameSetTypeId = t.string,
	gameSetTargetId = t.optional(t.number),
	topicDataPosition = t.optional(t.number),
	nativeAdData = t.optional(t.string),
	pageName = t.optional(t.string),
	tileType = t.string,
	actionType = t.optional(t.string)
})
local v8

if fFlagTraversalHistoryDiscoveryTelemetry then
	v8 = t.strictInterface({
		placeId = t.string,
		universeId = t.string,
		sortEntryIndex = t.string,
		pageName = t.optional(t.string)
	})
end

local v9 = {
	["PlayButton"] = nil,
	PlayButton = strictInterface2,
	[Constants.Context.ExperienceTile] = strictInterface3,
	[Constants.Context.SearchExperienceTile] = strictInterface4,
	[Constants.Context.PeopleListInHomePage] = strictInterface5,
	[Constants.Context.GamePlayIntentInPlacesList] = strictInterface6,
	shareLinks = strictInterface8,
	PlayGameFromPlayTogether = strictInterface,
	PlayGameFromLinkCard = strictInterface7
}

local chatInviteCard = Constants.Context.ChatInviteCard

if not fFlagEnableExperienceInviteCardJoinAnalytics then
	v7 = nil
end

v9[chatInviteCard] = v7

v9[Constants.Context.PlayerContextualMenu] = strictInterface9
v9[Constants.Context.HoldToPlayLauncher] = strictInterface10
local inExpHistoryTile = Constants.Context.InExpHistoryTile

if not fFlagTraversalHistoryDiscoveryTelemetry then
	v8 = nil
end

v9[inExpHistoryTile] = v8

local instantPlay = Constants.Context.InstantPlay

if not fFlagLuaAppContinueSortInstantPlay then
	strictInterface3 = nil
end

v9[instantPlay] = strictInterface3

local function addMobileAdvertisingIdToEventParams(p2)
	local item = AppStorageService:GetItem("MobileAdvertisingId")

	if item and item ~= "" then
		p2.mobileAdvertisingId = item
	end
end

return function(object, p2, state)
	if v9[p2] == nil then
		discoveryEventErrorLogger.reportError(
			"GamePlayIntentMissingInterface",
			`Missing interface for eventContext {p2} to type check gamePlayIntent event parameters`,
			{ eventContext = p2 }
		)
	else
		local v10, v11 = v9[p2](state)

		if not v10 then
			discoveryEventErrorLogger.reportError("GamePlayIntentInvalidInterface", v11)
		end
	end

	local analyticsData = state.analyticsData

	if not state.interactionUuid then
		state.interactionUuid = HttpService:GenerateGUID(false)
	end

	if not state.contentType then
		state.contentType = "Game"
	end

	if not state.actionType then
		state.actionType = "PlayButtonClick"
	end

	if fFlagLuaAppGamePlayIntentEventMobileAdsId then
		local item = AppStorageService:GetItem("MobileAdvertisingId")

		if item and item ~= "" then
			state.mobileAdvertisingId = item
		end
	end

	if fFlagLuaAppMigrateGameEventsTelemetryService then
		local joined = {
			placeId = state.placeId,
			rootPlaceId = state.rootPlaceId,
			universeId = state.universeId,
			referralSource = state.referralSource,
			sortIndex = state.sortIndex,
			sortEntryIndex = state.sortEntryIndex,
			gameSetTypeId = state.gameSetTypeId,
			gameSetTargetId = state.gameSetTargetId,
			linkId = state.linkId,
			linkType = state.linkType,
			linkStatus = state.linkStatus,
			conversationId = state.conversationId,
			joinAttemptId = state.joinAttemptId,
			friendId = state.friendId,
			pageName = state.pageName,
			rowOnPage = state.rowOnPage,
			appliedFilters = state.appliedFilters,
			topicDataPosition = state.topicDataPosition,
			nativeAdData = state.nativeAdData,
			interactionUuid = state.interactionUuid,
			contentType = state.contentType,
			actionType = state.actionType,
			positionInRow = state.positionInRow,
			rowNumber = state.rowNumber,
			feedRowNumber = state.feedRowNumber,
			heroUnitId = state.heroUnitId,
			mobileAdvertisingId = 0,
			loadSource = 0,
			launchData = 0,
			sortSubId = 0,
			tileType = 0
		}

		local v10 = if fFlagLuaAppGamePlayIntentEventMobileAdsId then state.mobileAdvertisingId else nil
		joined.mobileAdvertisingId = v10

		joined.loadSource = state.loadSource
		local v11 = if state.launchData then state.launchData else nil
		joined.launchData = v11
		joined.sortSubId = state.sortSubId
		joined.tileType = state.tileType

		if analyticsData then
			joined = Cryo.Dictionary.join(analyticsData, joined)
		end

		TelemetryService:LogEvent(v5, {
			eventContext = p2,
			standardizedFields = { "addSessionInfo", "addSessionId", "addOSInfo" },
			customFields = joined,
			legacyOverrideTargetForEventIngest = getPlatformTarget()
		})
	else
		local joined = {
			placeId = state.placeId,
			rootPlaceId = state.rootPlaceId,
			universeId = state.universeId,
			referralSource = state.referralSource,
			sortIndex = state.sortIndex,
			sortEntryIndex = state.sortEntryIndex,
			gameSetTypeId = state.gameSetTypeId,
			gameSetTargetId = state.gameSetTargetId,
			linkId = state.linkId,
			linkType = state.linkType,
			linkStatus = state.linkStatus,
			conversationId = state.conversationId,
			joinAttemptId = state.joinAttemptId,
			friendId = state.friendId,
			pageName = state.pageName,
			rowOnPage = state.rowOnPage,
			appliedFilters = state.appliedFilters,
			topicDataPosition = state.topicDataPosition,
			nativeAdData = state.nativeAdData,
			interactionUuid = state.interactionUuid,
			contentType = state.contentType,
			actionType = state.actionType,
			positionInRow = state.positionInRow,
			rowNumber = state.rowNumber,
			feedRowNumber = state.feedRowNumber,
			heroUnitId = state.heroUnitId,
			mobileAdvertisingId = 0,
			loadSource = 0,
			launchData = 0,
			sortSubId = 0,
			tileType = 0
		}

		local v10 = if fFlagLuaAppGamePlayIntentEventMobileAdsId then state.mobileAdvertisingId else nil
		joined.mobileAdvertisingId = v10

		joined.loadSource = state.loadSource
		local v11 = if state.launchData then state.launchData else nil
		joined.launchData = v11
		joined.sortSubId = state.sortSubId
		joined.tileType = state.tileType

		if analyticsData then
			joined = Cryo.Dictionary.join(analyticsData, joined)
		end

		object:sendEventDeferred(p2, "gamePlayIntent", joined)
	end

	if fFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
		local v13 = {
			placeId = state.placeId,
			rootPlaceId = state.rootPlaceId,
			universeId = state.universeId,
			referralSource = state.referralSource,
			sortIndex = state.sortIndex,
			sortEntryIndex = state.sortEntryIndex,
			gameSetTypeId = state.gameSetTypeId,
			gameSetTargetId = state.gameSetTargetId,
			linkId = state.linkId,
			linkType = state.linkType,
			linkStatus = state.linkStatus,
			conversationId = state.conversationId,
			joinAttemptId = state.joinAttemptId,
			friendId = state.friendId,
			pageName = state.pageName,
			rowOnPage = state.rowOnPage,
			appliedFilters = state.appliedFilters,
			topicDataPosition = state.topicDataPosition,
			nativeAdData = state.nativeAdData,
			interactionUuid = state.interactionUuid,
			contentType = state.contentType,
			actionType = state.actionType,
			positionInRow = state.positionInRow,
			rowNumber = state.rowNumber,
			feedRowNumber = state.feedRowNumber,
			heroUnitId = state.heroUnitId,
			mobileAdvertisingId = 0,
			loadSource = 0,
			launchData = 0,
			sortSubId = 0,
			tileType = 0
		}

		local v14 = if fFlagLuaAppGamePlayIntentEventMobileAdsId then state.mobileAdvertisingId else nil
		v13.mobileAdvertisingId = v14

		v13.loadSource = state.loadSource
		local v15 = if state.launchData then state.launchData else nil
		v13.launchData = v15
		v13.sortSubId = state.sortSubId
		v13.tileType = state.tileType
		TelemetryService:LogEvent(v6, {
			eventContext = p2,
			standardizedFields = { "addSessionInfo", "addSessionId", "addOSInfo" },
			customFields = v13,
			legacyOverrideTargetForEventIngest = getPlatformTarget()
		})
	end
end
