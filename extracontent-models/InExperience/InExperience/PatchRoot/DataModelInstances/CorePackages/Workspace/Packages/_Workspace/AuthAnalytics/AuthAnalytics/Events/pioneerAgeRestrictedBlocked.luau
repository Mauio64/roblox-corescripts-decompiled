local parent = script.Parent.Parent
local checkAndSendEvent = require(parent.Utils.checkAndSendEvent)

return function(p: string, source: string, playabilityStatus: string?)
	checkAndSendEvent(p, "pioneerAgeRestrictedBlocked", {
		source = source,
		playabilityStatus = playabilityStatus
	})
end
