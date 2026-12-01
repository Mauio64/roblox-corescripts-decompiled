local module = require("@luauforge/bundled/dNJ")
local communityListRouting = require("@luauforge/bundled/dNO").CommunityListRouting

return function(p2)
	if communityListRouting.getIsCompactTouch(false) then
		return module.PolicyDependent
	end

	return module.Visible
end
