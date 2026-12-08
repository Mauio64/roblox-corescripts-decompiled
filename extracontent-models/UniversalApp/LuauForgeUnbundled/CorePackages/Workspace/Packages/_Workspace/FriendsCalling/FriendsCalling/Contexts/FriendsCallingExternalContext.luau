local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")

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
