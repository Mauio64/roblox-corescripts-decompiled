local module = require("@luauforge/bundled/dQC")
local splitPaneStore = require("@luauforge/bundled/dYt").SplitPaneStore

return function(p2)
	if splitPaneStore.isSplitEnabledNow() then
		return module.Visible
	end

	return module.PolicyDependent
end
