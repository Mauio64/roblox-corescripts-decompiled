local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
require(parent.AppChat.ConversationListTrailingItems)

local FriendRequestRowContainer = require(script.Parent.FriendRequestRow.FriendRequestRowContainer)
local InServerUserRowContainer = require(script.Parent.InServerUserRow.InServerUserRowContainer)
local SuggestedUserRowPlaceholder = require(script.Parent.SuggestedUserRowPlaceholder)

local function renderSuggestedUser(props, onConversationActivated)
	if props.kind == "suggestedUserPlaceholder" then
		return React.createElement(SuggestedUserRowPlaceholder)
	end

	if props.source ~= "friendRequest" then
		return React.createElement(InServerUserRowContainer, {
			userId = props.userId,
			onConversationActivated = onConversationActivated
		})
	end

	if props.request == nil then
		return nil
	end

	return React.createElement(FriendRequestRowContainer, {
		request = props.request,
		onConversationActivated = onConversationActivated
	})
end

return renderSuggestedUser
