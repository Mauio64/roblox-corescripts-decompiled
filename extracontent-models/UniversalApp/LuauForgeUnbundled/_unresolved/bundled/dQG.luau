local module = require("@luauforge/bundled/dQC")
local communityListRouting = require("@luauforge/bundled/dQH").CommunityListRouting

return function(p2)
	if communityListRouting.getIsCompactTouch(false) then
		return module.PolicyDependent
	end

	return module.Visible
end
