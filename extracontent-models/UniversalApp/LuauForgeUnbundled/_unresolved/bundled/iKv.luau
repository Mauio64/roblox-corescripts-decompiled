local actionHandlers = require("@luauforge/bundled/iKu").ActionHandlers
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local v5 = actionHandlers.create()

require("@luauforge/bundled/cpV").Handlers.registerLocalUserIdSignalsActionHandlers(v5)

require("@luauforge/bundled/iKw").registerDiscoverySignalsActionHandlers(v5)

if SharedFlags.FFlagUseSignalsForStartup then
	require("@luauforge/bundled/iKC")(v5)
end

if SharedFlags.FFlagUseSignalsForSiteMessage and not SharedFlags.FFlagSignalsNavP3Final then
	require("@luauforge/bundled/iKD")(v5)
end

if require("@luauforge/bundled/iKE") then
	require("@luauforge/bundled/iKF")(v5)
end

return v5
