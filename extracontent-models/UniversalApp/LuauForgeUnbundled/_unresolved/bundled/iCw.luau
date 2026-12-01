local actionHandlers = require("@luauforge/bundled/iCo").ActionHandlers
local getStartupStore = require("@luauforge/bundled/gnV").GetStartupStore
local module = require("@luauforge/bundled/coi")

local function handleClearUserSpecificData(): boolean
	getStartupStore(false).reset()
	return false
end

return function(p2)
	actionHandlers.register(p2, module.name, handleClearUserSpecificData)
end
