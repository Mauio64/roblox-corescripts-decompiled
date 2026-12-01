local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SignalsReact")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiCoreSystem")
local getSduiApiStore = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/getSduiApiStore")

local fFlagSduiSignalStateNoStaleRead = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SharedFlags").FFlagSduiSignalStateNoStaleRead

local function useComponentConfig(p2, p3)
	local v5 = React.useCallback(function(p4)
		local v6 = if p3 then `{p2}_{p3}` else nil

		return getSduiApiStore().getRootConfig(p2, p4, v6)
	end, { p2, p3 })

	if fFlagSduiSignalStateNoStaleRead then
		return SduiCoreSystem.useCurrentSignalState(v5)
	end

	return SignalsReact.useSignalState(v5)
end

return useComponentConfig
