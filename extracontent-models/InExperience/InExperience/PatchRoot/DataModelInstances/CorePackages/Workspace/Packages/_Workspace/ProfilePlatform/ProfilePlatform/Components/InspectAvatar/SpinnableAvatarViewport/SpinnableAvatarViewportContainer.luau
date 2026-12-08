local parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(parent.React)

local SpinnableAvatarViewportView = require(script.Parent.SpinnableAvatarViewportView)
local useSpinnableAvatarViewportViewModel = require(script.Parent.useSpinnableAvatarViewportViewModel)

local function SpinnableAvatarViewportContainer(p)
	local v = useSpinnableAvatarViewportViewModel(p)
	return React.createElement(SpinnableAvatarViewportView, v)
end

return SpinnableAvatarViewportContainer
