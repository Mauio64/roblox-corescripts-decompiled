local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local CurrentAvatarPreviewView = require(script.Parent.CurrentAvatarPreviewView)
local useCurrentAvatarPreviewViewModel = require(script.Parent.useCurrentAvatarPreviewViewModel)

local function CurrentAvatarPreview()
	local v = useCurrentAvatarPreviewViewModel()
	return React.createElement(CurrentAvatarPreviewView, v)
end

return CurrentAvatarPreview
