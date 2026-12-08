local module = require("@luauforge/deferred/eFB")

local module2 = require("@luauforge/deferred/eFR")

local function useCoHubAnalytics(p2)
	return (module.useMemo(function()
		return module2({ infoForAllEvents = p2 })
	end, { p2 }))
end

return useCoHubAnalytics
