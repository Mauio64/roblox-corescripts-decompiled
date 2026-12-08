local module = require("@luauforge/bundled/iMr")
local sduiActionType = module.SduiActionType
local getSduiActionHandlerRegistry = module.getSduiActionHandlerRegistry
local getSduiTelemetryHandlerNameRegistry = module.getSduiTelemetryHandlerNameRegistry

local fFlagEnableGroupSidebarSdui = require("@luauforge/bundled/iMs").FFlagEnableGroupSidebarSdui

local function registerGroupsActions()
	local v5 = {
		[sduiActionType.OpenGroupPane] = fFlagEnableGroupSidebarSdui and {
			lazyHandler = function()
				return require("@luauforge/bundled/iNG")
			end,
			skipUnifiedLogging = true
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)

	if fFlagEnableGroupSidebarSdui then
		getSduiTelemetryHandlerNameRegistry().registerTelemetryHandlers({
			GroupSidebarExploreClick = {
				lazyHandler = function()
					return require("@luauforge/bundled/iNH")
				end
			}
		})
	end
end

return registerGroupsActions
