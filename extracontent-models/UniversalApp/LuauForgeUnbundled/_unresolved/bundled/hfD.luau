local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module = require("@luauforge/bundled/gxh")

local module2 = require("@luauforge/bundled/egY")
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dPr").NavigationCommands else nil

local v5 = {
	{ name = avatarScreen.AvatarExperienceRoot }
}

return function(p2, p3, p4)
	return function(object)
		object:dispatch(module2(p2, p3))

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.to(navigationCommands.fromLegacyPage(v5[#v5]), p4)
		else
			object:dispatch(module(v5, p4))
		end
	end
end
