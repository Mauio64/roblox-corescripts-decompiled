local actionHandlers = require("@luauforge/bundled/iCo").ActionHandlers
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local v5 = actionHandlers.create()

require("@luauforge/bundled/coj").Handlers.registerLocalUserIdSignalsActionHandlers(v5)

require("@luauforge/bundled/iCq").registerDiscoverySignalsActionHandlers(v5)

if SharedFlags.FFlagUseSignalsForStartup then
	require("@luauforge/bundled/iCw")(v5)
end

if SharedFlags.FFlagUseSignalsForSiteMessage and not SharedFlags.FFlagSignalsNavP3Final then
	require("@luauforge/bundled/iCx")(v5)
end

if require("@luauforge/bundled/iCy") then
	require("@luauforge/bundled/iCz")(v5)
end

return v5
