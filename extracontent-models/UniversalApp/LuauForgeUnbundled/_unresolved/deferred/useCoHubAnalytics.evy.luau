local module = require("@luauforge/deferred/evj")

local module2 = require("@luauforge/deferred/evz")

local function useCoHubAnalytics(p2)
	return (module.useMemo(function()
		return module2({ infoForAllEvents = p2 })
	end, { p2 }))
end

return useCoHubAnalytics
