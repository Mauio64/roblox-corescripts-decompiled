local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
local UserList = require(parent.UserList)

local useInServerUserRowViewModel = require(script.Parent.useInServerUserRowViewModel)

local function InServerUserRowContainer(p)
	local v = useInServerUserRowViewModel(p)

	if v == nil then
		return nil
	end

	return React.createElement(UserList.UserRow, v)
end

return InServerUserRowContainer
