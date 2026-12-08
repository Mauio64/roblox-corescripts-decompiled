local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local AppBlox = require(parent.AppBlox)
local useCloseWithBackButton = AppBlox.useCloseWithBackButton
local AppComposition = require(parent.AppComposition)
local CompositionTags = AppComposition.CompositionTags
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local constants = require(Groups.Common.constants)
local GroupHeaderSkeleton = require(script.Parent.GroupHeaderSkeleton)

local function GroupPageFrameView(props)
	local onCloseActivated = props.onCloseActivated
	local closeCallback = React.useCallback(function()
		if onCloseActivated then
			onCloseActivated()
		end
	end, { onCloseActivated })
	local v

	if props.includeNavigationHeaderBar then
		v = closeCallback
	end

	local ref = useCloseWithBackButton(nil, v)
	local v2 = Foundation.Hooks.useTokens()

	local createElement = React.createElement
	local view = Foundation.View
	local navigationHeader

	if props.includeNavigationHeaderBar then
		navigationHeader = React.createElement(SduiSharedUtilities.SduiPageNavigationHeader, {
			title = props.title,
			contentTag = CompositionTags.ContentRegion.Header,
			layoutOrder = 1,
			navButtonType = "back",
			closeCallback = closeCallback
		})
	end

	local createElement2 = React.createElement
	local view2 = Foundation.View

	local createElement3 = React.createElement
	local scrollView = Foundation.ScrollView
	local v3 = {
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
	local header

	if props.headerConfigKey then
		header = React.createElement(SduiSharedUtilities.SduiFeatureEntryPoint, {
			appPage = AppPage.Groups,
			configKey = props.headerConfigKey,
			loadTimer = props.headerLoadTimer,
			loadingSlot = React.createElement(GroupHeaderSkeleton),
			shouldDisplayError = false,
			LayoutOrder = 1
		})
	end

	local v4 = {
		Scroll = createElement3(scrollView, v3, {
			Header = header,
			Content = React.createElement(Foundation.View, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y",
				padding = Vector2.new(v2.Size.Size_800, 0),
				sizeConstraint = {
					MaxSize = Vector2.new(constants.COMMUNITY_CONTENT_MAX_WIDTH + 2 * v2.Size.Size_800, 1e999)
				},
				testId = "GroupPageFrame.Content"
			}, {
				Clip = React.createElement(
					Foundation.View,
					{ tag = "size-full-0 auto-y clip", testId = "GroupPageFrame.Content.Clip" },
					props.children
				)
			})
		}),
		Snackbar = 0
	}
	local snackbar

	if props.snackbar then
		snackbar = React.createElement(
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
		)
	end

	v4.Snackbar = snackbar
	return createElement(view, {
		testId = "GroupPageFrame",
		tag = "col size-full bg-surface-0",
		ref = ref
	}, {
		NavigationHeader = navigationHeader,
		Body = createElement2(view2, { LayoutOrder = 2, tag = "fill size-full-0" }, v4)
	})
end

return React.memo(GroupPageFrameView)
