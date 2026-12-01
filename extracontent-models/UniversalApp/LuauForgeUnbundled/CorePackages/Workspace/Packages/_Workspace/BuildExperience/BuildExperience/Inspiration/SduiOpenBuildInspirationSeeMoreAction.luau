local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam

local BuildInspirationPageScopeFields = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationPageScopeFields")
local getBuildInspirationPageScopeHandler = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationPageScopeHandler")

local function SduiOpenBuildInspirationSeeMoreAction(p2, p3, p4, p5)
	local actionParams = p2 and p2.actionParams
	local v5 = if actionParams then getStringParam(actionParams, "sort") else nil

	if v5 == nil or string.match(v5, "^%s*$") then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenBuildInspirationSeeMore,
				message = "Missing or blank sort",
				propName = "sort"
			},
			p4.appPage
		)
		return
	end

	local v6 = getBuildInspirationPageScopeHandler(p4, BuildInspirationPageScopeFields.OpenSeeMore, sduiActionType.OpenBuildInspirationSeeMore)

	if v6 then
		v6(v5)
	end
end

return SduiOpenBuildInspirationSeeMoreAction
