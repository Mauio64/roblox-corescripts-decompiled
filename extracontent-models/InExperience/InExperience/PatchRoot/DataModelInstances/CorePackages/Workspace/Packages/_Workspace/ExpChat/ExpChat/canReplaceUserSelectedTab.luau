local ExpChat = script:FindFirstAncestor("ExpChat")

local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)

local function canReplaceUserSelectedTab(flag: boolean?): boolean
	return not (isStickyTabRestoreEnabled() and flag)
end

return canReplaceUserSelectedTab
