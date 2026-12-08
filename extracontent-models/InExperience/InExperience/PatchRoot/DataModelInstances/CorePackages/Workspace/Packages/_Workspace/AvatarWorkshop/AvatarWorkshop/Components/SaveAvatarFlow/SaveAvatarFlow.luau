local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local SaveAvatarFlowView = require(script.Parent.SaveAvatarFlowView)
local useSaveAvatarFlowViewModel = require(script.Parent.useSaveAvatarFlowViewModel)

local function SaveAvatarFlow(_)
	local v = useSaveAvatarFlowViewModel()
	return React.createElement(SaveAvatarFlowView, v)
end

return SaveAvatarFlow
