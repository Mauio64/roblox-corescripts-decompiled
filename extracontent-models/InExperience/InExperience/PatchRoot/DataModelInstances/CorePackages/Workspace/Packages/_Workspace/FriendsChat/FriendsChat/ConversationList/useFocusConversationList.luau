local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent

local React = require(parent.React)
local ChatUIPrimitives = require(parent.ChatUIPrimitives)
local useStableSignal = ChatUIPrimitives.Hooks.useStableSignal
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local useContainerFocusBehavior = ReactFocusNavigation.useContainerFocusBehavior

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsChatConversationListFocusNav = SharedFlags.FFlagFriendsChatConversationListFocusNav

local FFlagFriendsChatUseViewRecyclerConversationList = require(FriendsChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local useConsumeFocusConversationListRequest = require(script.Parent.useConsumeFocusConversationListRequest)
local useFocusRecycledConversationList = require(script.Parent.useFocusRecycledConversationList)

local function useFocusConversationList(callback, p: string?)
	local v = nil
	local v2, v3

	if not FFlagFriendsChatConversationListFocusNav then
		return v3, v2, v
	end

	local v4 = useFocusGuiObject()
	local v5
	v5, v2 = useStableSignal(nil)

	local v6 = React.useCallback(function(p2)
		callback(false).resetAllTransparency()
		v4(p2)
	end, { callback, v4 })

	useConsumeFocusConversationListRequest(v5, v6)
	local v7

	if FFlagFriendsChatUseViewRecyclerConversationList then
		v, v7 = useFocusRecycledConversationList(p, v6)
	else
		v7 = nil
	end

	v3 = useContainerFocusBehavior(React.useMemo(function()
		return {
			getTargets = function()
				if v7 ~= nil then
					return v7()
				end

				local v8 = v5(false)

				if v8 == nil then
					return {}
				end

				return { v8 }
			end
		}
	end, { v5, v7 }), nil)

	return v3, v2, v
end

return useFocusConversationList
