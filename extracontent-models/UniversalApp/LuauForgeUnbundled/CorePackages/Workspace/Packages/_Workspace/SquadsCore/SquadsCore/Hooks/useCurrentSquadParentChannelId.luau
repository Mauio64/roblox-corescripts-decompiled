local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/React")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/RoactUtils").Hooks.RoactRodux.useSelector

function LUAUWEAVE_MODULE_GLOBALS_bzG_useCurrentSquadParentChannelId()
	return (useSelector((React.useCallback(function(p2)
		if
			p2.Squad
			and p2.Squad.Squad
			and p2.Squad.Squad.currentSquad
			and p2.Squad.Squad.currentSquad.parentChannelId ~= ""
		then
			return p2.Squad.Squad.currentSquad.parentChannelId
		end

		return nil
	end, {}))))
end

return LUAUWEAVE_MODULE_GLOBALS_bzG_useCurrentSquadParentChannelId
