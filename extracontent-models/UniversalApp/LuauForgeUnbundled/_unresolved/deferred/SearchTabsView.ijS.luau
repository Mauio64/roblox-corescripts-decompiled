local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useSheetNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FoundationFork/Sheet/useSheetNavigation")

local function SearchTabsView(props)
	return React.createElement(Foundation.View, { tag = "size-full-0 auto-y" }, {
		Divider = React.createElement(Foundation.Divider, {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			testId = "--discovery-search-tabs-divider"
		}),
		TabInset = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y",
			ZIndex = 2,
			padding = {
				left = UDim.new(0, props.leftRightPadding),
				right = UDim.new(0, props.leftRightPadding)
			}
		}, {
			Tabs = React.createElement(Foundation.Tabs, {
				tabs = props.tabs,
				activeTabId = props.activeTabId,
				onActivated = props.onActivated,
				size = useSheetNavigation.size,
				fillBehavior = Foundation.Enums.FillBehavior.Fit,
				testId = "--discovery-search-tabs"
			})
		})
	})
end

return SearchTabsView
