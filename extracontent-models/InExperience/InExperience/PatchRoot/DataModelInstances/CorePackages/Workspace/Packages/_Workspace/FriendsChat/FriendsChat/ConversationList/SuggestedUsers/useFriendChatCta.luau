local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local Foundation = require(parent.Foundation)
local UserList = require(parent.UserList)
local ConversationChannels = require(parent.AppChat.ConversationChannels)
local GetConversationStore = require(parent.AppChat.GetConversationStore)

local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = UserList.Enums.ButtonTypes

local computed = Signals.createComputed(function(): nil
	return nil
end)

local function NOOP() end

local function findOneToOneConversationId(items, p: string)
	for _, item in items do
		if
			(item.type == ConversationChannels.Type.OneToOne or item.source == ConversationChannels.Source.Friends)
			and item.participants
			and table.find(item.participants, p)
		then
			return item.id
		end
	end

	return nil
end

local function useOneToOneConversationId(p: string, flag: boolean)
	local v = React.useMemo(function()
		if not flag then
			return computed
		end

		local conversationStore = GetConversationStore(false)
		return Signals.createComputed(function(p2)
			return findOneToOneConversationId(conversationStore.getConversations(p2), p)
		end)
	end, { p, flag })
	return SignalsReact.useSignalState(v)
end

local function useFriendChatCta(p: string, flag: boolean, callback)
	local v = useOneToOneConversationId(p, flag)
	local v2 = React.useMemo(function()
		if v == nil or callback == nil then
			return nil
		end

		return function()
			callback(v)
		end
	end, { v, callback })
	return React.useMemo(function()
		return {
			type = ButtonTypes.Chat,
			variant = ButtonVariant.Standard,
			onActivated = v2 or NOOP,
			isDisabled = v2 == nil or nil,
			minWidth = UserList.DefaultPrimaryCtaMinWidth,
			maxWidth = UserList.DefaultPrimaryCtaMaxWidth
		}
	end, { v2 }), v2
end

return useFriendChatCta
