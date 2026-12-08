local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local navigateToEventDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/VirtualEvents").navigateToEventDetails
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RobloxAppEnums").AppPage
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local fFlagLuaAppSduiEventDetailsEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppSduiEventDetailsEnabled
local fFlagSduiActionsInheritPageSource = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiActionsInheritPageSource
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

return function(p2, p3, p4, p5)
	local actionParams = if p2 then p2.actionParams or nil else nil

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = "OpenEventDetails", message = "Missing actionParams" },
			p4.appPage
		)
		return
	end

	assert(actionParams, "actionParams must exist")

	local eventId = actionParams.eventId

	if eventId == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = "OpenEventDetails",
				message = "Missing eventId",
				propName = "eventId"
			},
			p4.appPage
		)
		return
	end

	local universeId = actionParams.universeId or p3 and p3.analyticsData and p3.analyticsData.universeId
	local v5

	if fFlagSduiActionsInheritPageSource then
		v5 = getActionTelemetryFieldValue(p2, p3, "channel")
	end

	local navigation = p4.dependencies.getNavigation()

	if not fFlagLuaAppSduiEventDetailsEnabled then
		navigation.navigate(appPage.EventDetails, {
			extraProps = {
				currentTime = DateTime.now(),
				virtualEventId = tostring(eventId)
			}
		})

		return
	end

	local v7 = tostring(eventId)
	local v8 = if universeId then tostring(universeId) else nil
	local v9 = if v5 ~= nil and v5 ~= "" then tostring(v5) else nil
	navigateToEventDetails(navigation, v7, v8, v9)
end
