local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Foundation")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/UserList")
require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/AppCommonLib")
local screenSizeImpressionsTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Impressions").ScreenSizeImpressionsTracker

local userListLayoutAdaptor = module3.UserListLayoutAdaptor
local layoutMode = module3.Enums.LayoutMode

local function TrustedFriendCandidatesSectionView(props)
	if props.isVisible then
		return React.createElement(Foundation.View, {
			tag = "col size-full-0 auto-y padding-top-xlarge",
			testId = "TrustedFriendCandidatesSectionView",
			LayoutOrder = props.layoutOrder,
			ref = props.containerRef,
			onAbsolutePositionChanged = props.onLayoutChanged,
			onAbsoluteSizeChanged = props.onLayoutChanged
		}, {
			UserList = React.createElement(userListLayoutAdaptor, {
				layoutMode = layoutMode.Vertical,
				header = { title = props.title },
				entities = props.entities,
				isScrollEnabled = false,
				hasMore = props.hasMore,
				onLoadMore = props.onLoadMore,
				renderRow = props.renderRow,
				onRowSelectedOverride = props.onRowSelected
			}),
			ImpressionsTracker = React.createElement(screenSizeImpressionsTracker, {
				parentRef = props.containerRef,
				pageContext = props.impressions.pageContext,
				dataUpdatedTimestamp = props.impressions.dataUpdatedTimestamp,
				impressionsTag = props.impressions.impressionsTag,
				sendImpressions = props.impressions.sendImpressions,
				scrollViewPositionChangedSignal = props.impressions.scrollViewPositionChangedSignal
			})
		})
	end

	return nil
end

return TrustedFriendCandidatesSectionView
