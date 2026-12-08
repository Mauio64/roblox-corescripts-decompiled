local parent = script.Parent.Parent
local checkAndSendEvent = require(parent.Utils.checkAndSendEvent)

return function(p: string, source: string)
	checkAndSendEvent(p, "pioneerAgeRestrictedLinkOutFailed", { source = source })
end
