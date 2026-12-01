local module = require("@luauforge/deferred/esG")
local getRootNavigation = require("@luauforge/deferred/esH").getRootNavigation
local appPage = require("@luauforge/deferred/etG").AppPage

local function useExitSchools(p2)
	return module.useCallback(function()
		getRootNavigation(p2).clearAppScreens({ appPage.Schools })
	end, { p2 })
end

return useExitSchools
