local module = require("@luauforge/bundled/dNJ")
local splitPaneStore = require("@luauforge/bundled/dQl").SplitPaneStore

return function(p2)
	if splitPaneStore.isSplitEnabledNow() then
		return module.Visible
	end

	return module.PolicyDependent
end
