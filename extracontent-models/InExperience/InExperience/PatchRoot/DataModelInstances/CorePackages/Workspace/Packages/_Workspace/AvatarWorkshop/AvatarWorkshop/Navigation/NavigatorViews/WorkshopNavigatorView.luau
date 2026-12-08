local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Foundation = require(parent.Foundation)
local RoactNavigation = require(parent.RoactNavigation)
local React = require(parent.React)

require(AvatarWorkshop.Navigation.NavigationTypes)
local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local HorizontalLayout = require(AvatarWorkshop.Components.HorizontalLayout)
local VerticalLayout = require(AvatarWorkshop.Components.VerticalLayout)
local TopBar = require(AvatarWorkshop.Components.TopBar)
local CurrentAvatarPreview = require(AvatarWorkshop.Components.AvatarPreview.CurrentAvatarPreview)
local SaveAvatarFlow = require(AvatarWorkshop.Components.SaveAvatarFlow.SaveAvatarFlow)
local WorkshopToastHost = require(AvatarWorkshop.Components.WorkshopToastHost.WorkshopToastHost)
local ScreenTitles = require(AvatarWorkshop.Constants.ScreenTitles)
local getActiveRoute = require(AvatarWorkshop.Navigation.getActiveRoute)
local SharedFlags = require(parent.SharedFlags)
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight

local function WorkshopLayout(p)
	local v = React.useContext(WorkshopWindowContext)

	local navigation = p.navigation
	local activeRoute = getActiveRoute(navigation)
	local routeName = activeRoute.routeName
	local routeName2 = navigation.state.routes[1].routeName

	local v2 = FFlagAlignSideSheetWindowCloseRight and not v.verticalLayout and routeName == routeName2

	local createElement = React.createElement
	local v3 = {
		titleKey = ScreenTitles[routeName],
		onClose = v.onClose,
		onBack = routeName ~= routeName2 and function()
			navigation.navigate(routeName2)
		end or nil,
		hideClose = 0
	}
	local hideClose

	if FFlagAlignSideSheetWindowCloseRight then
		hideClose = v2
	end

	v3.hideClose = hideClose
	local element = createElement(TopBar, v3)

	local element2 = React.createElement(RoactNavigation.RobloxSwitchView, p)
	local descriptor = p.descriptors[activeRoute.key]
	local options

	if descriptor then
		options = descriptor.options
	end

	local actionBar

	if options then
		actionBar = options.actionBar
	end

	local actionBar2

	if actionBar then
		actionBar2 = React.createElement(actionBar)
	end

	if v.verticalLayout then
		local createElement2 = React.createElement
		local v4 = {
			headerSlot = element,
			topItemSlot = React.createElement(CurrentAvatarPreview),
			bottomItemSlot = React.createElement(Foundation.View, {
				tag = "size-full-full padding-top-xlarge"
			}, {
				Content = element2
			}),
			footerSlot = 0
		}
		local footerSlot

		if actionBar2 then
			footerSlot = React.createElement(
				Foundation.View,
				{
					tag = "size-full-0 auto-y padding-top-medium padding-x-xlarge padding-bottom-large"
				},
				{ ActionBar = actionBar2 }
			)
		end

		v4.footerSlot = footerSlot
		return createElement2(VerticalLayout, v4)
	else
		local createElement2 = React.createElement
		local onClose

		if v2 then
			onClose = v.onClose
		end

		local children = {
			headerSlot = element,
			onClose = onClose,
			leftItemSlot = React.createElement(Foundation.View, { tag = "size-full-full" }, {
				Content = element2
			}),
			rightItemSlot = 0
		}

		local createElement3 = React.createElement
		local view = Foundation.View

		local v4 = {
			Preview = React.createElement(Foundation.View, {
				tag = "fill size-full-0",
				LayoutOrder = 1
			}, {
				AvatarPreview = React.createElement(CurrentAvatarPreview)
			}),
			ActionBar = 0
		}
		local actionBar3

		if actionBar2 then
			actionBar3 = React.createElement(
				Foundation.View,
				{ tag = "size-full-0 auto-y padding-medium", LayoutOrder = 2 },
				{ ActionBar = actionBar2 }
			)
		end

		v4.ActionBar = actionBar3
		children.rightItemSlot = createElement3(view, { tag = "col size-full-full" }, v4)
		return createElement2(HorizontalLayout, children)
	end
end

local function WorkshopNavigatorView(p)
	return React.createElement(Foundation.View, { tag = "size-full-full" }, {
		Layout = React.createElement(WorkshopLayout, p),
		SaveAvatarFlow = React.createElement(SaveAvatarFlow),
		Toast = React.createElement(WorkshopToastHost)
	})
end

return WorkshopNavigatorView
