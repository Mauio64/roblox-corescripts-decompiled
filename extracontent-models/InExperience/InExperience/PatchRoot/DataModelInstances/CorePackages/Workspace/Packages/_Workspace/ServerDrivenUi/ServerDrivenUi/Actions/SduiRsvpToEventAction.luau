local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local DataHydration = require(parent.DataHydration)
local Foundation = require(parent.Foundation)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local VirtualEvents = require(parent.VirtualEvents)

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local RobloxAppEnums2 = require(parent.RobloxAppEnums)
local CentralOverlayType = RobloxAppEnums2.CentralOverlayType
local CentralOverlay = require(parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local executeAction = SduiCoreSystem.executeAction
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry
local getExperienceEventInfoStore = DataHydration.ExperienceEvents.getExperienceEventInfoStore
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore

local SharedFlags = require(parent.SharedFlags)
local FFlagEventRsvpPushUpsellEnabled = SharedFlags.FFlagEventRsvpPushUpsellEnabled
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags2.FFlagSignalsNavP3Dispatch

local defineFastInt = game:DefineFastInt("EventRsvpPushUpsellDelayMs", 1500)

local set = {
	[AppPage.ExperienceDetail] = true,
	[AppPage.GameDetail] = true,
	[AppPage.EventDetails] = true
}

local function showRsvpSuccessToast(data, p: string, title: string, derivedField: string)
	local title2 = data.dependencies.localization:Format("Feature.VirtualEvents.Label.ReminderSetForEventTime"):gsub(
		"{(.-)}",
		{ eventName = title, eventTime = derivedField }
	)

	getSduiPageEntrySnackbarStore().show(p, {
		title = title2,
		icon = Foundation.Enums.IconName.CircleCheck
	})
end

local function requestPushUpsell(p, data, eventId: string, universeId: string, onSettled)
	if getSduiActionHandlerRegistry().getActionHandlerConfig(SduiActionType.FetchPrompts) == nil then
		onSettled(false)
		return
	end

	local clientAttributes = { eventId = eventId }

	if universeId ~= "" then
		clientAttributes.universeId = universeId
	end

	executeAction({
		actionType = SduiActionType.FetchPrompts,
		actionParams = {
			entryPoint = "AppEventRsvpGoing",
			clientAttributes = clientAttributes,
			includePushPermissionClientAttributes = true,
			onSettled = onSettled
		}
	}, p, data)
end

local function ignoreSettled(_: boolean) end

local function getCurrentPage(p) -- 2 equivalent calls inferred from this helper
	local NavigationRodux = require(parent.NavigationRodux)
	local currentPage = nil
	p.dependencies.dispatch(function(object)
		local v

		if FFlagSignalsNavP3Dispatch then
			v = NavigationRodux.GetLegacyNavigationStore(false).getCurrentPage(false)
		else
			v = NavigationRodux.Selectors.selectCurrentLegacyPage(object:getState())
		end

		currentPage = v
	end)
	return currentPage
end

local function isStillOnRsvpPage(data, p, p2: string): boolean
	local currentPage = getCurrentPage(data) -- inferred equivalent call

	if currentPage == nil then
		return false
	end

	if p ~= nil and p.rnKey ~= nil and currentPage.rnKey == p.rnKey then
		return true
	end

	local extraProps = currentPage.extraProps
	return currentPage.name == AppPage.EventDetails
		and extraProps ~= nil
		and tostring(extraProps.eventId or extraProps.virtualEventId) == p2
end

local function handleGoingWithPushUpsell(experienceEventInfoStore, eventId: string, entryPointKey: string, flag: boolean, p, p2, p3, data)
	local notificationsModalIdentifier = (p2 and p2.actionParams or {}).notificationsModalIdentifier
	local universeId = tostring(getActionTelemetryFieldValue(p2, p3, "universeId", ""))

	local function openEventNotificationsModal() -- 2 equivalent calls inferred from this helper
		data.dependencies.dispatch(SetCentralOverlay(CentralOverlayType.SduiOverlay, {
			configKey = data.configKey,
			identifier = notificationsModalIdentifier,
			appPage = data.appPage
		}))
	end

	local function getEventInfo() -- 2 equivalent calls inferred from this helper
		local experienceEventInfo = experienceEventInfoStore.getExperienceEventInfo(eventId)
		return experienceEventInfo and experienceEventInfo.data and experienceEventInfo.data(false)
	end

	if flag and notificationsModalIdentifier then
		if not pcall(requestPushUpsell, p3, data, tostring(eventId), universeId, function(flag2: boolean)
			if not flag2 then
				openEventNotificationsModal() -- inferred equivalent call
			end
		end) then
			openEventNotificationsModal() -- inferred equivalent call
		end
	else
		local eventInfo = getEventInfo() -- inferred equivalent call

		if not eventInfo then
			return
		end

		local title = eventInfo.title

		local derivedField = experienceEventInfoStore.calculateDerivedField(
			"formattedStartDate",
			eventInfo,
			false,
			data.dependencies.localization
		)

		if title and derivedField and eventInfo.userRsvp then
			showRsvpSuccessToast(data, entryPointKey, title, derivedField)
			task.delay(defineFastInt / 1000, function()
				local eventInfo2 = getEventInfo() -- inferred equivalent call

				if not (eventInfo2 and eventInfo2.userRsvp and isStillOnRsvpPage(data, p, tostring(eventId))) then
					return
				end

				requestPushUpsell(p3, data, tostring(eventId), universeId, ignoreSettled)
			end)
		end
	end
end

return function(p, p2, data, _)
	local actionParams

	if p then
		actionParams = p.actionParams or nil
	else
		actionParams = nil
	end

	if actionParams == nil then
		data.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = "RsvpToEvent", message = "Missing actionParams" },
			data.appPage
		)
		return
	end

	assert(actionParams, "actionParams must exist")

	local eventId = actionParams.eventId

	if eventId == nil then
		data.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = "RsvpToEvent", message = "Missing eventId", propName = "eventId" },
			data.appPage
		)
		return
	end

	local userRsvp = actionParams.userRsvp

	VirtualEvents.fireVirtualEventRSVP({
		virtualEventId = tostring(eventId),
		universeId = tostring(getActionTelemetryFieldValue(p, p2, "universeId", "")),
		channel = tostring(getActionTelemetryFieldValue(p, p2, "channel", "")),
		status = userRsvp and "going" or "notGoing"
	})
	local v

	if FFlagEventRsvpPushUpsellEnabled and userRsvp == true and set[data.appPage] then
		v = getCurrentPage(data) -- inferred equivalent call
	else
		v = nil
	end

	local experienceEventInfoStore = getExperienceEventInfoStore(false)
	local v2 = experienceEventInfoStore.patchRsvpStatus(eventId, userRsvp)

	if v2 then
		local entryPointKey = actionParams.entryPointKey or data.configKey

		v2:andThen(function(p3)
			if userRsvp ~= true or not entryPointKey then
				return
			end

			local v3 = p3 and p3.shouldSeeNotificationsUpsellModal == true

			if FFlagEventRsvpPushUpsellEnabled and set[data.appPage] then
				handleGoingWithPushUpsell(experienceEventInfoStore, eventId, entryPointKey, v3, v, p, p2, data)

				return
			end

			local notificationsModalIdentifier = actionParams.notificationsModalIdentifier

			if v3 and notificationsModalIdentifier then
				data.dependencies.dispatch(SetCentralOverlay(CentralOverlayType.SduiOverlay, {
					configKey = data.configKey,
					identifier = notificationsModalIdentifier,
					appPage = data.appPage
				}))

				return
			end

			local experienceEventInfo = experienceEventInfoStore.getExperienceEventInfo(eventId)
			local v4 = experienceEventInfo and experienceEventInfo.data and experienceEventInfo.data(false)

			if not v4 then
				return
			end

			local title = v4.title
			local derivedField = experienceEventInfoStore.calculateDerivedField(
				"formattedStartDate",
				v4,
				false,
				data.dependencies.localization
			)

			if title and derivedField and v4.userRsvp then
				showRsvpSuccessToast(data, entryPointKey, title, derivedField)
			end
		end):catch(function(): nil
			return nil
		end)
	end
end
