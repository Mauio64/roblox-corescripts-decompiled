local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/RobloxAppEnums").AppPage
local useCloseWithBackButton = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppBlox").useCloseWithBackButton
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppComposition").CompositionTags
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")

local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")
local GroupHeaderSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/GroupPageFrame/GroupHeaderSkeleton")

local function GroupPageFrameView(props)
	local onCloseActivated = props.onCloseActivated
	local v5 = React.useCallback(function()
		if onCloseActivated then
			onCloseActivated()
		end
	end, { onCloseActivated })
	local v8 = if props.includeNavigationHeaderBar then v5 else nil
	local v9 = useCloseWithBackButton(nil, v8)
	local v10 = Foundation.Hooks.useTokens()

	local createElement = React.createElement
	local view = Foundation.View

	local v13 = if props.includeNavigationHeaderBar then React.createElement(SduiSharedUtilities.SduiPageNavigationHeader, {
		title = props.title,
		contentTag = compositionTags.ContentRegion.Header,
		layoutOrder = 1,
		navButtonType = "back",
		closeCallback = v5
	}) else nil

	local createElement2 = React.createElement
	local view2 = Foundation.View

	local createElement3 = React.createElement
	local scrollView = Foundation.ScrollView
	local v16 = {
		tag = "size-full",
		testId = "GroupPageFrame.Scroll",
		scrollingFrameRef = props.scrollingFrameRef,
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(1, 0, 0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = props.scrollingEnabled,
			scrollBarVisibility = Foundation.Enums.Visibility.Auto
		}
	}

	local v18 = if props.headerConfigKey then React.createElement(SduiSharedUtilities.SduiFeatureEntryPoint, {
		appPage = appPage.Groups,
		configKey = props.headerConfigKey,
		loadTimer = props.headerLoadTimer,
		loadingSlot = React.createElement(GroupHeaderSkeleton),
		shouldDisplayError = false,
		LayoutOrder = 1
	}) else nil
	local v15 = {
		Scroll = createElement3(scrollView, v16, {
			Header = v18,
			Content = React.createElement(Foundation.View, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y",
				padding = Vector2.new(v10.Size.Size_800, 0),
				sizeConstraint = {
					MaxSize = Vector2.new(
						constants.COMMUNITY_CONTENT_MAX_WIDTH + 2 * v10.Size.Size_800,
						1e999
					)
				},
				testId = "GroupPageFrame.Content"
			}, {
				Clip = React.createElement(
					Foundation.View,
					{
						tag = "size-full-0 auto-y clip",
						testId = "GroupPageFrame.Content.Clip"
					},
					props.children
				)
			})
		}),
		Snackbar = 0
	}

	local v19 = if props.snackbar then React.createElement(
		Foundation.View,
		{
			tag = "position-top-center anchor-top-center auto-xy padding-top-large",
			ZIndex = 2,
			testId = "GroupPageFrame.Snackbar"
		},
		{
			Snackbar = React.createElement(Foundation.Snackbar_DEPRECATED, {
				title = props.snackbar.title,
				icon = props.snackbar.icon,
				onClose = props.onSnackbarDismissed
			})
		}
	) else nil
	v15.Snackbar = v19
	return createElement(
		view,
		{ testId = "GroupPageFrame", tag = "col size-full bg-surface-0", ref = v9 },
		{
			NavigationHeader = v13,
			Body = createElement2(view2, { LayoutOrder = 2, tag = "fill size-full-0" }, v15)
		}
	)
end

return React.memo(GroupPageFrameView)
