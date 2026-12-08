local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local InGameAvatarPreviewView = require(script.Parent.InGameAvatarPreviewView)
local useInGameAvatarPreviewViewModel = require(script.Parent.useInGameAvatarPreviewViewModel)

local function InGameAvatarPreviewContainer(p)
	local v = useInGameAvatarPreviewViewModel(p)
	return React.createElement(InGameAvatarPreviewView, v)
end

return InGameAvatarPreviewContainer
