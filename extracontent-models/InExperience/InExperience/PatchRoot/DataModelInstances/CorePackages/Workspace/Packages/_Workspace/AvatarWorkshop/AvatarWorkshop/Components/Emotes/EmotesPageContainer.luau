local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)

require(AvatarWorkshop.Constants.InventoryPagesData)
local useNavigation = require(AvatarWorkshop.Hooks.useNavigation)
require(script.Parent.EmotesPageTypes)
local EmotesPageView = require(script.Parent.EmotesPageView)
local useEmotesPageViewModel = require(script.Parent.useEmotesPageViewModel)

local function EmotesPageContainer(_)
	local v = useEmotesPageViewModel({
		pageData = useNavigation().getParam("pageData")
	})
	return React.createElement(EmotesPageView, v)
end

return EmotesPageContainer
