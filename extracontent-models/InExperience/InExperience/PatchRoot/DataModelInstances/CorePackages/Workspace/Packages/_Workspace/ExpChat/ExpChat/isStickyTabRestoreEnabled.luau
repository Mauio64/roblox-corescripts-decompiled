local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsIxpEnabled = require(ExpChat.Flags.FFlagExpChatStickyTabsIxpEnabled)

local function isStickyTabRestoreEnabled()
	return FFlagExpChatStickyTabs and FFlagExpChatStickyTabsIxpEnabled
end

return isStickyTabRestoreEnabled
