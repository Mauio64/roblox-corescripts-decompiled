local GameInviteConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/GameInviteConstants")
require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/gameInviteModalType")

function LUAUWEAVE_MODULE_GLOBALS_dqF_isTriggerDDI(p2): boolean
	return p2 == GameInviteConstants.Triggers.DeveloperSingle or p2 == GameInviteConstants.Triggers.DeveloperMultiple
end

function LUAUWEAVE_MODULE_GLOBALS_dqF_isTriggerGameMenu(p2): boolean
	return p2 == GameInviteConstants.Triggers.GameMenu
end

return {
	isTriggerDDI = LUAUWEAVE_MODULE_GLOBALS_dqF_isTriggerDDI,
	isTriggerGameMenu = LUAUWEAVE_MODULE_GLOBALS_dqF_isTriggerGameMenu
}
