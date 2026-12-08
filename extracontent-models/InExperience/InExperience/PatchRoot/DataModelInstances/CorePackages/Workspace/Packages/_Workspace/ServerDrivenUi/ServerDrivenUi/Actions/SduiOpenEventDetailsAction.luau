local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local VirtualEvents = require(parent.VirtualEvents)
local navigateToEventDetails = VirtualEvents.navigateToEventDetails
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiEventDetailsEnabled = SharedFlags.FFlagLuaAppSduiEventDetailsEnabled
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiActionsInheritPageSource = SharedFlags2.FFlagSduiActionsInheritPageSource
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

return function(p, p2, p3, _)
	local actionParams

	if p then
		actionParams = p.actionParams or nil
	end

	if actionParams == nil then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = "OpenEventDetails", message = "Missing actionParams" },
			p3.appPage
		)
		return
	end

	assert(actionParams, "actionParams must exist")

	local eventId = actionParams.eventId

	if eventId == nil then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = "OpenEventDetails", message = "Missing eventId", propName = "eventId" },
			p3.appPage
		)
		return
	end

	local universeId = actionParams.universeId or p2 and p2.analyticsData and p2.analyticsData.universeId
	local v

	if FFlagSduiActionsInheritPageSource then
		v = getActionTelemetryFieldValue(p, p2, "channel")
	end

	local navigation = p3.dependencies.getNavigation()

	if not FFlagLuaAppSduiEventDetailsEnabled then
		navigation.navigate(AppPage.EventDetails, {
			extraProps = { currentTime = DateTime.now(), virtualEventId = tostring(eventId) }
		})

		return
	end

	local v2 = tostring(eventId)
	local v3

	if universeId then
		v3 = tostring(universeId)
	end

	local v4

	if not (v == nil or v == "") then
		v4 = tostring(v)
	end

	navigateToEventDetails(navigation, v2, v3, v4)
end
