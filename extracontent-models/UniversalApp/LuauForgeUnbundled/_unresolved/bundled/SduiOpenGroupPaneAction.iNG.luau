local module = require("@luauforge/bundled/iMr")
local groupSidebar = require("@luauforge/bundled/iMD").getGroupSidebar()
local actions = groupSidebar.actions
local destinations = groupSidebar.destinations

local function SduiOpenGroupPaneAction(p2, p3, data)
	local actionParams = p2 and p2.actionParams or {}
	local stringParam = module.SduiActionParams.getStringParam(actionParams, "source")
	local stringParam2 = module.SduiActionParams.getStringParam(actionParams, "destination")

	if stringParam2 == "" then
		stringParam2 = nil
	end

	local groupId = actionParams.groupId
	local v5

	if typeof(groupId) == "number" then
		v5 = tostring(groupId)
	else
		v5 = module.SduiActionParams.getStringParam(actionParams, "groupId")
	end

	if not (v5 and groupSidebar.isValidGroupId(v5)) then
		data.dependencies.logger.reportError(
			module.SduiErrors.SduiErrorType.InvalidActionParams,
			{ name = "OpenGroupPane", message = "Expected a positive groupId" },
			data.appPage
		)
		return
	end

	if stringParam2 and not destinations[stringParam2] then
		data.dependencies.logger.reportError(
			module.SduiErrors.SduiErrorType.InvalidActionParams,
			{
				name = "OpenGroupPane",
				message = `Unknown destination {stringParam2}`
			},
			data.appPage
		)
		return
	end

	local stringParam3 = module.SduiActionParams.getStringParam(actionParams, "forumCategoryShortId")
	local openGroup = actions.openGroup
	local configKey = data.configKey

	if stringParam2 ~= "posts" or stringParam3 == "" then
		stringParam3 = nil
	end

	openGroup(configKey, v5, stringParam, stringParam2, stringParam3)
end

return SduiOpenGroupPaneAction
