local actionHandlers = require("@luauforge/bundled/iKu").ActionHandlers
local getStartupStore = require("@luauforge/bundled/guV").GetStartupStore
local module = require("@luauforge/bundled/cpU")

local function handleClearUserSpecificData(): boolean
	getStartupStore(false).reset()
	return false
end

return function(p2)
	actionHandlers.register(p2, module.name, handleClearUserSpecificData)
end
