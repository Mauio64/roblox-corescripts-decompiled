local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local Foundation = require(parent.Foundation)
local ModelViewport = require(parent.ModelViewport)
local React = require(parent.React)

local View = Foundation.View
local Loading = Foundation.Loading

local function AvatarPreviewView(props)
	local createElement = React.createElement
	local v = {
		tag = "size-full",
		LayoutOrder = props.LayoutOrder,
		testId = "avatar-workshop-avatar-preview-view"
	}

	local v2 = {
		SceneContainer = React.createElement(View, {
			tag = "size-full",
			Visible = not props.isLoading,
			testId = "avatar-workshop-avatar-preview-scene"
		}, {
			Scene = React.createElement(ModelViewport.ModelViewportView, {
				sceneRefs = props.sceneRefs,
				inputHandlers = props.inputHandlers
			})
		}),
		LoadingContainer = 0
	}
	local loadingContainer

	if props.isLoading then
		loadingContainer = React.createElement(View, {
			tag = "row align-x-center align-y-center size-full"
		}, {
			Loading = React.createElement(Loading)
		})
	end

	v2.LoadingContainer = loadingContainer
	return createElement(View, v, v2)
end

return AvatarPreviewView
