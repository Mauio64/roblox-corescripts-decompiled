local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local View = Foundation.View
local ScrollView = Foundation.ScrollView

local ItemGrid = require(InExperienceShop.Components.ItemGrid)
require(InExperienceShop.Components.ItemRow)
local FFlagShopRobuxTermsDisclosure = require(InExperienceShop.Flags.FFlagShopRobuxTermsDisclosure)
local RobuxTermsDisclosure

if FFlagShopRobuxTermsDisclosure then
	RobuxTermsDisclosure = require(InExperienceShop.Components.RobuxTermsDisclosure)
else
	RobuxTermsDisclosure = nil
end

local SharedFlags = require(parent.SharedFlags)
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local Analytics = require(InExperienceShop.Analytics)
local shopPageType

if Analytics then
	shopPageType = Analytics.Constants.ShopPageType
else
	shopPageType = nil
end

local useShopImpressionsDetector = require(InExperienceShop.Hooks.useShopImpressionsDetector)

require(InExperienceShop.Types)

local function CategoryPageView(props)
	local showRobuxTermsDisclosure = props.showRobuxTermsDisclosure == true
	local isMobile = not isSubjectToDesktopPolicies()

	local v = useShopImpressionsDetector({
		pageType = not shopPageType and "" or shopPageType.Category,
		isPageActive = true,
		externalScrollSignal = nil
	})

	local onCanvasPositionChanged = React.useCallback(function(_)
		v.onLayoutChange()
	end, { v.onLayoutChange })

	local createElement = React.createElement
	local v2 = {
		tag = "fill size-full-0",
		testId = "CategoryPageView",
		LayoutOrder = props.LayoutOrder
	}

	local createElement2 = React.createElement
	local v3 = {
		Size = UDim2.fromScale(1, 1),
		onCanvasPositionChanged = onCanvasPositionChanged,
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromScale(1, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			scrollBarVisibility = Foundation.Enums.Visibility.None
		}
	}

	local createElement3 = React.createElement
	local v4 = {
		tag = showRobuxTermsDisclosure and "col gap-medium size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge" or "size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
		ref = v.gridRef,
		onAbsoluteSizeChanged = function(_)
			v.onLayoutChange()
		end
	}
	local disclosure

	if showRobuxTermsDisclosure and RobuxTermsDisclosure then
		disclosure = React.createElement(RobuxTermsDisclosure, {
			isMobile = isMobile,
			LayoutOrder = 1
		})
	end

	return createElement(View, v2, {
		Scroll = createElement2(ScrollView, v3, {
			Content = createElement3(View, v4, {
				Disclosure = disclosure,
				Grid = React.createElement(ItemGrid, {
					LayoutOrder = showRobuxTermsDisclosure and 2 or nil,
					items = props.items,
					itemsPerRow = props.itemsPerRow,
					sectionId = props.sectionId,
					onItemActivated = props.onItemActivated,
					renderTile = props.renderTile,
					isFeaturedDoubleWidthRobux = props.isFeaturedDoubleWidthRobux,
					gap = "gap-large",
					onGridLayoutChange = v.onLayoutChange
				})
			})
		}),
		ImpressionsDetector = v.impressionsDetector
	})
end

return CategoryPageView
