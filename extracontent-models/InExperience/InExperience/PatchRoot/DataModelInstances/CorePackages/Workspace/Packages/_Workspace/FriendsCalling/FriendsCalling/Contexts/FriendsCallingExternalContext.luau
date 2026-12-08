local parent = script:FindFirstAncestor("FriendsCalling").Parent

local React = require(parent.React)

local context = React.createContext({
	tryMuteExperienceVoice = function() end,
	onOpenChat = nil
})

return {
	Context = context,
	useFriendsCallingExternal = function()
		return React.useContext(context)
	end
}
