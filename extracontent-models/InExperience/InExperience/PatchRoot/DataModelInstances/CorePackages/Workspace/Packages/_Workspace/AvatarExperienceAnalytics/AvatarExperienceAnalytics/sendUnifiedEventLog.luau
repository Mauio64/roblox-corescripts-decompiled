local SessionService = game:GetService("SessionService")
local parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local Cryo = require(parent.Cryo)
local AppCommonLib = require(parent.AppCommonLib)
local isRunningInStudio = AppCommonLib.isRunningInStudio
local DebugPanel = require(parent.DebugPanel)
local Devices = require(parent.Devices)
local DeviceTier = Devices.DeviceTier

local AnalyticsService = require(script.Parent.AnalyticsService)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventPageStore = require(script.Parent.Store.UnifiedEventPageStore)
local UnifiedEventCounterAggregator = require(script.Parent.Lib.UnifiedEventCounterAggregator)
local JourneySession = require(script.Parent.Lib.JourneySession)
local AXUnifiedEventFilter = require(script.Parent.AXUnifiedEventFilter)
require(script.Parent.Generated.UnifiedEventTypes)
local checkUnifiedEventFields = require(script.Parent.checkUnifiedEventFields)

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlags.FFlagAXSendUnifiedEventLogWithInstance
local FFlagAXDebugPanelImpressed = AvatarExperienceFlags.FFlagAXDebugPanelImpressed
local FFlagAXUnifiedEventPageContext = AvatarExperienceFlags.FFlagAXUnifiedEventPageContext
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession = AvatarExperienceFlags.FFlagAXUnifiedEventJourneySession

local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface

local defineFastFlag = game:DefineFastFlag("AXSendUnifiedEventsInStudio", false)

local deviceMemoryTier = DeviceTier.GetDeviceMemoryTier()

return function(p, instance, p2)
	if FFlagAXUnifiedEventPageContext then
		local sessionTag = SessionService:GetSessionTag("level2a")
		local pageFields = UnifiedEventPageStore.getPageFields()
		local join = Cryo.Dictionary.join
		local v = {
			navigationPage = pageFields.navigationPage,
			navigationOpaquePage = pageFields.navigationOpaquePage,
			sessionTag = 0
		}

		if sessionTag == nil or sessionTag == "" then
			sessionTag = UnifiedEventPageStore.UNKNOWN
		end

		v.sessionTag = sessionTag
		p = join(v, p)
	end

	local joined = Cryo.Dictionary.join({
		deviceTier = deviceMemoryTier or "Unknown"
	}, p)

	if FFlagAXUnifiedEventJourneySession then
		joined = Cryo.Dictionary.join(joined, { journeySessionId = JourneySession.get() })
	end

	if FFlagAXUnifiedEventStrictPayloads and joined.surface == nil then
		joined = Cryo.Dictionary.join(joined, { surface = UnifiedLoggingSurface.UNDEFINED_SURFACE })
	end

	if FFlagAXDebugPanelImpressed then
		local notify = DebugPanel.AnalyticsFeed.notify

		if not FFlagAXSendUnifiedEventLogWithInstance then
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

	if FFlagAXUnifiedEventCounters then
		local v

		if p2 == nil or p2.filterPassed == nil then
			v = AXUnifiedEventFilter.filter(joined, { skipReporting = true })
		else
			v = p2.filterPassed
		end

		local v2

		if FFlagAXUnifiedEventStrictPayloads and (p2 == nil or not p2.skipConformanceCheck) then
			v2 = checkUnifiedEventFields(joined)
		end

		UnifiedEventCounterAggregator.record(joined, v, v2)
	end

	AnalyticsService.EventStream:sendTelemetryEvent(
		UnifiedEventLogConstants.EVENT_NAME,
		UnifiedEventLogConstants.EVENT_NAME,
		joined
	)
end
