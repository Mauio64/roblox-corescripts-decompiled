local actionHandlers = require("@luauforge/bundled/iKu").ActionHandlers
local getSiteMessageStore = require("@luauforge/bundled/fNL").GetSiteMessageStore
local module = require("@luauforge/bundled/dJQ")
local module2 = require("@luauforge/bundled/dJR")

local function handleNavigationSiteAlertRefresh(): boolean
	getSiteMessageStore(false).refreshSiteAlertInfo(true)
	return false
end

return function(p2)
	actionHandlers.register(p2, module.name, handleNavigationSiteAlertRefresh)
	actionHandlers.register(p2, module2.name, handleNavigationSiteAlertRefresh)
end
