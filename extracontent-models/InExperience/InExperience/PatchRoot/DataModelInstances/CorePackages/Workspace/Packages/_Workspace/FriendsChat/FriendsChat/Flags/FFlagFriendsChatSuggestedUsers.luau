local parent = script:FindFirstAncestor("FriendsChat").Parent
local SharedFlags = require(parent.SharedFlags)

local FFlagFriendsChatUseViewRecyclerConversationList = require(script.Parent.FFlagFriendsChatUseViewRecyclerConversationList)

return SharedFlags.FFlagFriendsChatSuggestedUsers and FFlagFriendsChatUseViewRecyclerConversationList
