local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local ExperienceStoreServerDrivenUi = require(parent.ExperienceStoreServerDrivenUi)
local navigateToDevStoreSeeAll = ExperienceStoreServerDrivenUi.navigateToDevStoreSeeAll

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(p, _, p2, _)
	local actionParams = p and p.actionParams or nil

	if actionParams == nil then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.OpenExperienceStoreSeeAll, message = "Missing actionParams" },
			p2.appPage
		)
		return
	end

	local universeId = actionParams.universeId

	if typeof(universeId) == "string" and universeId ~= "" then
		navigateToDevStoreSeeAll(p2.dependencies.getNavigation(), universeId)
	else
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.OpenExperienceStoreSeeAll,
				message = `Invalid or missing universeId: {tostring(universeId)}`,
				propName = "universeId"
			},
			p2.appPage
		)
	end
end
