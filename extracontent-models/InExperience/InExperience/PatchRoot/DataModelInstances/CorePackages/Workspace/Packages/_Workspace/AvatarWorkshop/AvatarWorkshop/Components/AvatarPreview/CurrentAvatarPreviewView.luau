local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local InGameAvatarPreviewContainer = require(AvatarWorkshop.Components.InGameAvatarPreview.InGameAvatarPreviewContainer)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local function CurrentAvatarPreviewView(props)
	local createElement = React.createElement
	local view = Foundation.View
	local preview

	if props.avatarState then
		preview = React.createElement(InGameAvatarPreviewContainer, {
			avatarState = props.avatarState
		})
	elseif props.loadFailed then
		preview = React.createElement(
			Foundation.View,
			{ tag = "size-full padding-large", testId = "avatar-workshop-avatar-preview-error" },
			{
				ErrorState = React.createElement(Foundation.Empty, {
					text = props.loadErrorText,
					button = { text = props.tryAgainText, onActivated = props.onTryAgain }
				})
			}
		)
	else
		preview = React.createElement(
			Foundation.View,
			{
				tag = "row align-x-center align-y-center size-full",
				testId = "avatar-workshop-avatar-preview-loading"
			},
			{
				Loading = React.createElement(Foundation.Loading)
			}
		)
	end

	return createElement(view, { tag = "size-full-full", testId = "avatar-workshop-avatar-preview" }, {
		Preview = preview
	})
end

return CurrentAvatarPreviewView
