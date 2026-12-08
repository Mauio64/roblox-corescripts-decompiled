local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local AvatarPreviewView = require(script.Parent.AvatarPreviewView)
local useAvatarPreviewViewModel = require(script.Parent.useAvatarPreviewViewModel)

local function AvatarPreviewContainer(p)
	local v = useAvatarPreviewViewModel(p)
	return React.createElement(AvatarPreviewView, v)
end

return AvatarPreviewContainer
