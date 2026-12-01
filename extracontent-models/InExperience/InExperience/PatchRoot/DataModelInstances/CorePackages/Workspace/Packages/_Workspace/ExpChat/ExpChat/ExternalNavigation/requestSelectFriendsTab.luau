local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local ExpChatShared = require(parent.ExpChatShared)
local SharedFlags = require(parent.SharedFlags)
local FriendsChatTabName = require(parent.FriendsChat.FriendsChatTabName)
local requestSelectTab = require(ExpChat.ExternalNavigation.requestSelectTab)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local logStickyTabsExposure = require(ExpChat.StickyTabs.logStickyTabsExposure)

local FriendsChatChannelSelected = ExpChatShared.Actions.FriendsChatChannelSelected
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposure = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)

local function requestSelectFriendsTab(): boolean
	local store = ExpChatShared.context.store

	if store == nil then
		return false
	end

	local v

	if FFlagExpChatStickyTabs then
		v = selectSelectedTabName(store:getState())
	end

	if not requestSelectTab(FriendsChatTabName, FFlagExpChatStickyTabs and true or nil) then
		return false
	end

	if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposure then
		logStickyTabsExposure(FriendsChatTabName, v)
	end

	if not FFlagExpChatUseChannelTabsStore then
		store:dispatch(FriendsChatChannelSelected(FriendsChatTabName))
	end

	return true
end

return requestSelectFriendsTab
