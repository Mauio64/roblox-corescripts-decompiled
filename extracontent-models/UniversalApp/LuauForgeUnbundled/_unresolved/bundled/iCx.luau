local actionHandlers = require("@luauforge/bundled/iCo").ActionHandlers
local getSiteMessageStore = require("@luauforge/bundled/fIc").GetSiteMessageStore
local module = require("@luauforge/bundled/dGL")
local module2 = require("@luauforge/bundled/dGM")

local function handleNavigationSiteAlertRefresh(): boolean
	getSiteMessageStore(false).refreshSiteAlertInfo(true)
	return false
end

return function(p2)
	actionHandlers.register(p2, module.name, handleNavigationSiteAlertRefresh)
	actionHandlers.register(p2, module2.name, handleNavigationSiteAlertRefresh)
end
