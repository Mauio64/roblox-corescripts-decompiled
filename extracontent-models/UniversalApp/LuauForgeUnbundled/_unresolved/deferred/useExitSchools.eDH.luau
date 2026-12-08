local module = require("@luauforge/deferred/eCI")
local getRootNavigation = require("@luauforge/deferred/eCJ").getRootNavigation
local appPage = require("@luauforge/deferred/eDI").AppPage

local function useExitSchools(p2)
	return module.useCallback(function()
		getRootNavigation(p2).clearAppScreens({ appPage.Schools })
	end, { p2 })
end

return useExitSchools
