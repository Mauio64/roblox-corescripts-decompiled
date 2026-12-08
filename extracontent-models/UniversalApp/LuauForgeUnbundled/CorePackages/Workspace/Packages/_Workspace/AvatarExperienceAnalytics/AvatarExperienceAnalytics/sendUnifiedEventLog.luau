local SessionService = game:GetService("SessionService")

local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/Cryo")
local isRunningInStudio = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AppCommonLib").isRunningInStudio
local DebugPanel = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/DebugPanel")
local deviceTier = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/Devices").DeviceTier

local AnalyticsService = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/AnalyticsService")
local UnifiedEventLogConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/UnifiedEventLogConstants")
local UnifiedEventPageStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Store/UnifiedEventPageStore")
local UnifiedEventCounterAggregator = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Lib/UnifiedEventCounterAggregator")
local JourneySession = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Lib/JourneySession")
local AXUnifiedEventFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/AXUnifiedEventFilter")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/Generated/UnifiedEventTypes")
local checkUnifiedEventFields = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceAnalytics/checkUnifiedEventFields")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceFlags")
local fFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlags.FFlagAXSendUnifiedEventLogWithInstance
local fFlagAXDebugPanelImpressed = AvatarExperienceFlags.FFlagAXDebugPanelImpressed
local fFlagAXUnifiedEventPageContext = AvatarExperienceFlags.FFlagAXUnifiedEventPageContext
local fFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local fFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local fFlagAXUnifiedEventJourneySession = AvatarExperienceFlags.FFlagAXUnifiedEventJourneySession

local unifiedLoggingSurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceAnalytics/AvatarExperienceNavigation").Enums.UnifiedLoggingSurface

local defineFastFlag = game:DefineFastFlag("AXSendUnifiedEventsInStudio", false)

local deviceMemoryTier = deviceTier.GetDeviceMemoryTier()

return function(p2, instance, p3)
	if fFlagAXUnifiedEventPageContext then
		local v5 = SessionService:GetSessionTag("level2a")
		local pageFields = UnifiedEventPageStore.getPageFields()
		local join = Cryo.Dictionary.join
		local v6 = {
			navigationPage = pageFields.navigationPage,
			navigationOpaquePage = pageFields.navigationOpaquePage,
			sessionTag = 0
		}

		if v5 == nil or v5 == "" then
			v5 = UnifiedEventPageStore.UNKNOWN
		end

		v6.sessionTag = v5
		p2 = join(v6, p2)
	end

	local joined = Cryo.Dictionary.join({
		deviceTier = deviceMemoryTier or "Unknown"
	}, p2)

	if fFlagAXUnifiedEventJourneySession then
		joined = Cryo.Dictionary.join(joined, { journeySessionId = JourneySession.get() })
	end

	if fFlagAXUnifiedEventStrictPayloads and joined.surface == nil then
		joined = Cryo.Dictionary.join(joined, {
			surface = unifiedLoggingSurface.UNDEFINED_SURFACE
		})
	end

	if fFlagAXDebugPanelImpressed then
		local notify = DebugPanel.AnalyticsFeed.notify

		if not fFlagAXSendUnifiedEventLogWithInstance then
			instance = nil
		end

		notify({
			feedId = "ax.marketplaceLogging",
			fields = joined,
			instance = instance,
			eventName = UnifiedEventLogConstants.EVENT_NAME,
			ctx = UnifiedEventLogConstants.EVENT_NAME
		})
	end

	if isRunningInStudio() and not defineFastFlag then
		return
	end

	if fFlagAXUnifiedEventCounters then
		local v5

		if p3 == nil or p3.filterPassed == nil then
			v5 = AXUnifiedEventFilter.filter(joined, { skipReporting = true })
		else
			v5 = p3.filterPassed
		end

		local v6 = if fFlagAXUnifiedEventStrictPayloads and (p3 == nil or not p3.skipConformanceCheck) then checkUnifiedEventFields(joined) else nil

		UnifiedEventCounterAggregator.record(joined, v5, v6)
	end

	AnalyticsService.EventStream:sendTelemetryEvent(UnifiedEventLogConstants.EVENT_NAME, UnifiedEventLogConstants.EVENT_NAME, joined)
end
