local parent = script:FindFirstAncestor("FriendsChat").Parent

require(parent.AppChat.ConversationListTrailingItems)
require(parent.DataHydration.FriendsRequests)
local UserList = require(parent.UserList)

local RowLayoutMode = UserList.Enums.RowLayoutMode
local RowSize = UserList.Enums.RowSize

return {}
