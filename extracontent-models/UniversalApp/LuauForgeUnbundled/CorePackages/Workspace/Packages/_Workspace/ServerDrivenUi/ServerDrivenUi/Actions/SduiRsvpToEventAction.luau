local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/DataHydration")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedUtilities")
local VirtualEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VirtualEvents")

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RobloxAppEnums").AppPage
local centralOverlayType = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RobloxAppEnums").CentralOverlayType
local setCentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/CentralOverlay").Actions.SetCentralOverlay
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local executeAction = SduiCoreSystem.executeAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local getExperienceEventInfoStore = DataHydration.ExperienceEvents.getExperienceEventInfoStore
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore

local fFlagEventRsvpPushUpsellEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagEventRsvpPushUpsellEnabled
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSignalsNavP3Dispatch

local defineFastInt = game:DefineFastInt("EventRsvpPushUpsellDelayMs", 1500)

local set = {
	[appPage.ExperienceDetail] = true,
	[appPage.GameDetail] = true,
	[appPage.EventDetails] = true
}

local function showRsvpSuccessToast(data, p2, title, derivedField)
	local v5 = data.dependencies.localization:Format("Feature.VirtualEvents.Label.ReminderSetForEventTime"):gsub(
		"{(.-)}",
		{ eventName = title, eventTime = derivedField }
	)

	getSduiPageEntrySnackbarStore().show(p2, {
		title = v5,
		icon = Foundation.Enums.IconName.CircleCheck
	})
end

local function requestPushUpsell(p2, data, p3, universeId, onSettled)
	if getSduiActionHandlerRegistry().getActionHandlerConfig(sduiActionType.FetchPrompts) == nil then
		onSettled(false)
		return
	end

	local v5 = { eventId = p3 }

	if universeId ~= "" then
		v5.universeId = universeId
	end

	executeAction({
		actionType = sduiActionType.FetchPrompts,
		actionParams = {
			entryPoint = "AppEventRsvpGoing",
			clientAttributes = v5,
			includePushPermissionClientAttributes = true,
			onSettled = onSettled
		}
	}, p2, data)
end

local function ignoreSettled(p2) end

local function getCurrentPage(p2)
	local module6 = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/NavigationRodux")
	local currentPage = nil
	p2.dependencies.dispatch(function(object)
		currentPage = if fFlagSignalsNavP3Dispatch then module6.GetLegacyNavigationStore(false).getCurrentPage(false) else module6.Selectors.selectCurrentLegacyPage(object:getState())
	end)
	return currentPage
end

local function isStillOnRsvpPage(data, p2, p3): boolean
	local module6 = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/NavigationRodux")
	local v5 = nil
	data.dependencies.dispatch(function(object)
		v5 = if fFlagSignalsNavP3Dispatch then module6.GetLegacyNavigationStore(false).getCurrentPage(false) else module6.Selectors.selectCurrentLegacyPage(object:getState())
	end)
	local v6 = v5

	if v6 == nil then
		return false
	end

	if p2 ~= nil and p2.rnKey ~= nil and v6.rnKey == p2.rnKey then
		return true
	end

	local extraProps = v6.extraProps
	return v6.name == appPage.EventDetails
		and extraProps ~= nil
		and tostring(extraProps.eventId or extraProps.virtualEventId) == p3
end

local function handleGoingWithPushUpsell(experienceEventInfoStore, eventId, entryPointKey, p2, p3, p4, p5, data)
	local notificationsModalIdentifier = (p4 and p4.actionParams or {}).notificationsModalIdentifier
	local v5 = tostring(getActionTelemetryFieldValue(p4, p5, "universeId", ""))

	local function openEventNotificationsModal()
		data.dependencies.dispatch(setCentralOverlay(centralOverlayType.SduiOverlay, {
			configKey = data.configKey,
			identifier = notificationsModalIdentifier,
			appPage = data.appPage
		}))
	end

	local function getEventInfo()
		local experienceEventInfo = experienceEventInfoStore.getExperienceEventInfo(eventId)
		return experienceEventInfo and experienceEventInfo.data and experienceEventInfo.data(false)
	end

	if p2 and notificationsModalIdentifier then
		if not pcall(requestPushUpsell, p5, data, tostring(eventId), v5, function(p6)
			if not p6 then
				data.dependencies.dispatch(setCentralOverlay(centralOverlayType.SduiOverlay, {
					configKey = data.configKey,
					identifier = notificationsModalIdentifier,
					appPage = data.appPage
				}))
			end
		end) then
			data.dependencies.dispatch(setCentralOverlay(centralOverlayType.SduiOverlay, {
				configKey = data.configKey,
				identifier = notificationsModalIdentifier,
				appPage = data.appPage
			}))
		end
	else
		local experienceEventInfo = experienceEventInfoStore.getExperienceEventInfo(eventId)
		local v6 = experienceEventInfo and experienceEventInfo.data and experienceEventInfo.data(false)

		if not v6 then
			return
		end

		local title = v6.title

		local derivedField = experienceEventInfoStore.calculateDerivedField(
			"formattedStartDate",
			v6,
			false,
			data.dependencies.localization
		)

		if title and derivedField and v6.userRsvp then
			showRsvpSuccessToast(data, entryPointKey, title, derivedField)
			task.delay(defineFastInt / 1000, function()
				local experienceEventInfo2 = experienceEventInfoStore.getExperienceEventInfo(eventId)
				local v7 = experienceEventInfo2
					and experienceEventInfo2.data
					and experienceEventInfo2.data(false)

				if not (v7 and v7.userRsvp and isStillOnRsvpPage(data, p3, tostring(eventId))) then
					return
				end

				requestPushUpsell(p5, data, tostring(eventId), v5, ignoreSettled)
			end)
		end
	end
end

return function(p2, p3, data, p4)
	local actionParams = if p2 then p2.actionParams or nil else nil

	if actionParams == nil then
		data.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = "RsvpToEvent", message = "Missing actionParams" },
			data.appPage
		)
		return
	end

	assert(actionParams, "actionParams must exist")

	local eventId = actionParams.eventId

	if eventId == nil then
		data.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = "RsvpToEvent", message = "Missing eventId", propName = "eventId" },
			data.appPage
		)
		return
	end

	local userRsvp = actionParams.userRsvp

	VirtualEvents.fireVirtualEventRSVP({
		virtualEventId = tostring(eventId),
		universeId = tostring(getActionTelemetryFieldValue(p2, p3, "universeId", "")),
		channel = tostring(getActionTelemetryFieldValue(p2, p3, "channel", "")),
		status = userRsvp and "going" or "notGoing"
	})
	local v5

	if fFlagEventRsvpPushUpsellEnabled and userRsvp == true and set[data.appPage] then
		local module6 = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/NavigationRodux")
		local v6 = nil
		data.dependencies.dispatch(function(object)
			v6 = if fFlagSignalsNavP3Dispatch then module6.GetLegacyNavigationStore(false).getCurrentPage(false) else module6.Selectors.selectCurrentLegacyPage(object:getState())
		end)
		v5 = v6
	else
		v5 = nil
	end

	local experienceEventInfoStore = getExperienceEventInfoStore(false)
	local v6 = experienceEventInfoStore.patchRsvpStatus(eventId, userRsvp)

	if v6 then
		local entryPointKey = actionParams.entryPointKey or data.configKey

		v6:andThen(function(p5)
			if userRsvp ~= true or not entryPointKey then
				return
			end

			local v7 = p5 and p5.shouldSeeNotificationsUpsellModal == true

			if fFlagEventRsvpPushUpsellEnabled and set[data.appPage] then
				handleGoingWithPushUpsell(
					experienceEventInfoStore,
					eventId,
					entryPointKey,
					v7,
					v5,
					p2,
					p3,
					data
				)

				return
			end

			local notificationsModalIdentifier = actionParams.notificationsModalIdentifier

			if v7 and notificationsModalIdentifier then
				data.dependencies.dispatch(setCentralOverlay(centralOverlayType.SduiOverlay, {
					configKey = data.configKey,
					identifier = notificationsModalIdentifier,
					appPage = data.appPage
				}))

				return
			end

			local experienceEventInfo = experienceEventInfoStore.getExperienceEventInfo(eventId)
			local v8 = experienceEventInfo and experienceEventInfo.data and experienceEventInfo.data(false)

			if not v8 then
				return
			end

			local title = v8.title
			local derivedField = experienceEventInfoStore.calculateDerivedField(
				"formattedStartDate",
				v8,
				false,
				data.dependencies.localization
			)

			if title and derivedField and v8.userRsvp then
				showRsvpSuccessToast(data, entryPointKey, title, derivedField)
			end
		end):catch(function(): nil
			return nil
		end)
	end
end
