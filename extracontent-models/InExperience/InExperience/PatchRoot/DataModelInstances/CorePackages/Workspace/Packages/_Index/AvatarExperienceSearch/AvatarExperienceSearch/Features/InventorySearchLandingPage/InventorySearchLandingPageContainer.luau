local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)

local InventorySearchLandingPageView = require(script.Parent.InventorySearchLandingPageView)
local useInventorySearchLandingPageViewModel = require(script.Parent.useInventorySearchLandingPageViewModel)

local function InventorySearchLandingPageContainer(p)
	local v = useInventorySearchLandingPageViewModel(p)
	return React.createElement(InventorySearchLandingPageView, v)
end

return InventorySearchLandingPageContainer
