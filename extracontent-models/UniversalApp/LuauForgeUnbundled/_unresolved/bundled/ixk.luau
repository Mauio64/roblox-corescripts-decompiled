local module = require("@luauforge/bundled/dMt")
local module2 = require("@luauforge/bundled/epT")
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dMy").NavigationCommands else nil

return function(p2)
	return function(object)
		local v5 = { name = module.ChallengeNativeWrapper, extraProps = p2 }

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v5))
		else
			object:dispatch(module2(v5))
		end
	end
end
