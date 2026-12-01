local parent = script.Parent.Parent
local checkAndSendEvent = require(parent.Utils.checkAndSendEvent)

return function(p: string, source: string, action: string)
	checkAndSendEvent(p, "pioneerAgeRestrictedActionClicked", { source = source, action = action })
end
