local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local Screens = require(AvatarWorkshop.Navigation.Screens)
local TabsNavigatorView = require(AvatarWorkshop.Navigation.NavigatorViews.TabsNavigatorView)
local SlotsNavigatorView = require(AvatarWorkshop.Navigation.NavigatorViews.SlotsNavigatorView)
local InventoryGridContainer = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridContainer)
local EmotesPageContainer = require(AvatarWorkshop.Components.Emotes.EmotesPageContainer)
local createPagesNavigator = require(script.Parent.createPagesNavigator)
local createInventoryPageRoute = require(script.Parent.createInventoryPageRoute)
local createPageGroupRoute = require(script.Parent.createPageGroupRoute)
local SkinColorChipsNavigator = require(script.Parent.SkinColorChipsNavigator)

local Inventory = Screens.Inventory

return createPagesNavigator(TabsNavigatorView, {
	createInventoryPageRoute(Inventory.Avatars, InventoryGridContainer),
	createPageGroupRoute(Inventory.Body.Root, SlotsNavigatorView, {
		createInventoryPageRoute(Inventory.Body.FullBody, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Body.Head, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Body.Hair, InventoryGridContainer),
		{
			[Inventory.Body.Skin] = { screen = SkinColorChipsNavigator }
		}
	}),
	createPageGroupRoute(Inventory.Clothing.Root, SlotsNavigatorView, {
		createInventoryPageRoute(Inventory.Clothing.Top, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.Outterwear, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.Bottom, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.Shoes, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.ClassicShirt, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.ClassicPants, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Clothing.ClassicTShirt, InventoryGridContainer)
	}),
	createPageGroupRoute(Inventory.Accessories.Root, SlotsNavigatorView, {
		createInventoryPageRoute(Inventory.Accessories.Hat, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Face, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Neck, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Back, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Waist, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Shoulder, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Front, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Accessories.Gear, InventoryGridContainer)
	}),
	createPageGroupRoute(Inventory.Animations.Root, SlotsNavigatorView, {
		createInventoryPageRoute(Inventory.Animations.FullSet, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Idle, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Walk, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Run, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Jump, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Fall, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Climb, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Animations.Swim, InventoryGridContainer)
	}),
	createInventoryPageRoute(Inventory.Emotes, EmotesPageContainer),
	createPageGroupRoute(Inventory.Makeup.Root, SlotsNavigatorView, {
		createInventoryPageRoute(Inventory.Makeup.Looks, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Makeup.Eyes, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Makeup.Lips, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Makeup.Face, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Makeup.Eyelashes, InventoryGridContainer),
		createInventoryPageRoute(Inventory.Makeup.Eyebrows, InventoryGridContainer)
	})
}, { initialRouteName = Inventory.Body.Root })
