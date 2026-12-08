local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Loading = Foundation.Loading
local View = Foundation.View

local AvatarPreviewContainer = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)
require(script.Parent.useInGameAvatarPreviewViewModel)

local function InGameAvatarPreviewView(p)
	if p.previewProps then
		return React.createElement(AvatarPreviewContainer, p.previewProps)
	end

	return React.createElement(
		View,
		{ tag = "row align-x-center align-y-center size-full", LayoutOrder = p.LayoutOrder },
		{ Loading = React.createElement(Loading) }
	)
end

return InGameAvatarPreviewView
