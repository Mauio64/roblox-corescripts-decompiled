local navigateToDevStoreSeeAll = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/ExperienceStoreServerDrivenUi").navigateToDevStoreSeeAll

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(p2, p3, p4, p5)
	local actionParams = p2 and p2.actionParams or nil

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenExperienceStoreSeeAll,
				message = "Missing actionParams"
			},
			p4.appPage
		)
		return
	end

	local universeId = actionParams.universeId

	if typeof(universeId) == "string" and universeId ~= "" then
		navigateToDevStoreSeeAll(p4.dependencies.getNavigation(), universeId)
	else
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenExperienceStoreSeeAll,
				message = `Invalid or missing universeId: {tostring(universeId)}`,
				propName = "universeId"
			},
			p4.appPage
		)
	end
end
