local module = require("@luauforge/bundled/inY")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry

local fFlagEnableGroupSidebarSdui = require("@luauforge/bundled/inZ").FFlagEnableGroupSidebarSdui

local function registerGroupsActions()
	local v5 = {
		[sduiActionType.OpenGroupPane] = fFlagEnableGroupSidebarSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/iox")
			end
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerGroupsActions
