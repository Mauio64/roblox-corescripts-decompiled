local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent
local BuilderIcons = require(parent.BuilderIcons)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
require(parent.ReactFocusNavigation)
local MomentSearchTileView = require(script.Parent.MomentSearchTileView)
local MomentSearchDesktopPopover = require(script.Parent.MomentSearchDesktopPopover)
local MomentSearchRecommendationsSwimlane = require(script.Parent.MomentSearchRecommendationsSwimlane)
local MomentSearchExperienceCaption = require(script.Parent.MomentSearchExperienceCaption)
require(Moments.Components.Feed.FeedTypes)
local MomentsFeedSurface = require(Moments.Components.MomentsFeedSurface)
local MomentsBackHeader = require(Moments.Components.MomentsBackHeader)
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)

local View = Foundation.View
local Text = Foundation.Text
local ScrollView = Foundation.ScrollView
local Enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences

local v = { dampingRatio = 1, frequency = 4 }

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
}

local function noop() end

local function MomentSearchView(props)
	local v2 = props.presentation == "popover"
	local onCancel = props.onCancel or props.onBack
	local reducedMotion = usePreferences().reducedMotion
	local state, setState = React.useState(0)

	local v3, v4 = ReactOtter.useAnimatedBinding(v2 and 0 or 1)
	React.useEffect(function()
		if not v2 then
			v4(ReactOtter.instant(1))
		elseif reducedMotion then
			v4(ReactOtter.instant(1))
		else
			v4(ReactOtter.spring(1, v))
		end
	end, { v2, reducedMotion, v4 })

	local size = v3:map(function(p: number)
		return UDim2.new(p, (1 - p) * 400, 0, 0)
	end)

	local children = {}

	for k, recommendation in props.recommendations do
		children[recommendation.id] = React.createElement(
			View,
			{ LayoutOrder = k, Size = UDim2.fromOffset(110, 194), tag = "col gap-small" },
			{
				Tile = React.createElement(View, {
					LayoutOrder = 1,
					Size = UDim2.fromOffset(110, 154)
				}, {
					Content = React.createElement(MomentSearchTileView, recommendation)
				}),
				Title = React.createElement(MomentSearchExperienceCaption, {
					LayoutOrder = 2,
					title = recommendation.title,
					universeId = recommendation.universeId
				})
			}
		)
	end

	local children2 = {
		Layout = React.createElement("UIGridLayout", {
			CellPadding = UDim2.fromOffset(2, 2),
			CellSize = props.cellSize,
			FillDirectionMaxCells = props.columns,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	if props.status == "loading" and #props.results == 0 then
		for i = 1, 12 do
			children2[`loading-{i}`] = React.createElement(Foundation.Skeleton, {
				LayoutOrder = i,
				Size = props.cellSize
			})
		end
	else
		for k, result in props.results do
			local clone = table.clone(result)
			clone.LayoutOrder = k
			children2[result.id] = React.createElement(MomentSearchTileView, clone)
		end
	end

	local v5 = props.status == "error"
	local v6

	if props.status == "ready" and #props.results == 0 then
		v6 = not props.hasMore
	else
		v6 = false
	end

	local showLanding = props.showLanding
	local children3 = {}

	if showLanding and #props.recommendations == 0 then
		for i = 1, 5 do
			children3[`placeholder-{i}`] = React.createElement(
				View,
				{
					LayoutOrder = i,
					tag = "col gap-small",
					Size = UDim2.fromOffset(110, 194),
					testId = `--moments-search-recommended-placeholder-{i}`
				},
				{
					Tile = React.createElement(Foundation.Skeleton, {
						LayoutOrder = 1,
						Size = UDim2.fromOffset(110, 154)
					}),
					Title = React.createElement(Foundation.Skeleton, {
						LayoutOrder = 2,
						Size = UDim2.fromOffset(110, 16)
					})
				}
			)
		end
	end

	local header

	if props.selectedSource ~= nil then
		header = React.createElement(MomentsBackHeader, { onBack = props.onCloseViewer })
	end

	local recommendedTitle

	if showLanding then
		local createElement = React.createElement
		local v7 = {
			LayoutOrder = 1,
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = v2,
				["padding-medium"] = not v2
			},
			onActivated = 0,
			testId = "--moments-search-recommended"
		}
		local onActivated

		if #props.recommendations > 0 then
			onActivated = props.onOpenRecommendations
		end

		v7.onActivated = onActivated

		local v8 = {
			Title = React.createElement(Text, {
				LayoutOrder = 1,
				Text = props.labels.recommended,
				tag = "auto-xy text-heading-small content-emphasis"
			}),
			Chevron = 0
		}
		local chevron

		if #props.recommendations > 0 then
			chevron = React.createElement(Foundation.Icon, {
				LayoutOrder = 2,
				name = BuilderIcons.Icon.ChevronSmallRight,
				size = Enums.IconSize.Small
			})
		end

		v8.Chevron = chevron
		recommendedTitle = createElement(View, v7, v8)
	end

	local recommendations

	if showLanding then
		local createElement = React.createElement
		local v7 = { LayoutOrder = 2, gap = props.gap }

		if #props.recommendations > 0 then
			children3 = children
		end

		recommendations = createElement(MomentSearchRecommendationsSwimlane, v7, children3)
	end

	local grid

	if props.status ~= "idle" then
		grid = React.createElement(
			View,
			{ LayoutOrder = 3, tag = "size-full-0 auto-y", testId = "--moments-search-results" },
			children2
		)
	end

	local message

	if v5 or v6 then
		local createElement = React.createElement

		local createElement2 = React.createElement
		local text

		if v5 then
			text = props.labels.error
		else
			text = props.labels.empty
		end

		local v7 = {
			Title = createElement2(Text, {
				LayoutOrder = 1,
				Text = text,
				tag = "size-full-0 auto-y text-title-medium text-wrap content-emphasis"
			}),
			Retry = 0
		}
		local retry

		if v5 then
			retry = React.createElement(Foundation.Button, {
				LayoutOrder = 2,
				text = props.labels.retry,
				onActivated = props.onRetry,
				testId = "--moments-search-retry"
			})
		end

		v7.Retry = retry
		message = createElement(
			View,
			{
				LayoutOrder = 4,
				tag = "col align-x-center gap-medium size-full-0 auto-y padding-xlarge"
			},
			v7
		)
	end

	local more

	if props.hasMore and not v5 then
		more = React.createElement(
			View,
			{
				LayoutOrder = 5,
				tag = "col align-x-center size-full-0 auto-y padding-xlarge",
				testId = "--moments-search-more-container"
			},
			{
				Button = React.createElement(Foundation.Button, {
					text = props.labels.more,
					isDisabled = props.status == "loading",
					onActivated = props.onMore,
					testId = "--moments-search-more"
				})
			}
		)
	end

	local v7 = {
		RecommendedTitle = recommendedTitle,
		Recommendations = recommendations,
		Grid = grid,
		Message = message,
		More = more
	}
	local body

	if v2 then
		body = React.createElement(
			View,
			{ LayoutOrder = 2, tag = "col size-full-0 auto-y", testId = "--moments-search-scroll" },
			v7
		)
	else
		body = React.createElement(ScrollView, {
			LayoutOrder = 2,
			tag = "fill size-full-0",
			scrollingFrameRef = props.scrollRef,
			onAbsoluteSizeChanged = props.onSizeChanged,
			onCanvasPositionChanged = props.onScrolled,
			onAbsoluteCanvasSizeChanged = props.onLayoutChanged,
			onAbsoluteWindowSizeChanged = props.onLayoutChanged,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.Y
			},
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			},
			testId = "--moments-search-scroll"
		}, v7)
	end

	local createElement = React.createElement
	local v8 = {
		tag = {
			["col size-full-0 auto-y"] = v2,
			["col size-full"] = not v2
		},
		padding = props.padding,
		onAbsoluteSizeChanged = v2 and function(p)
			setState(p.AbsoluteSize.Y)
		end or nil,
		testId = "--moments-search-content"
	}

	local createElement2 = React.createElement
	local back

	if not v2 then
		back = React.createElement(Foundation.IconButton, {
			LayoutOrder = 1,
			icon = BuilderIcons.Icon.ChevronLargeLeft,
			onActivated = props.onBack,
			testId = "--moments-search-back"
		})
	end

	local createElement3 = React.createElement

	local createElement4 = React.createElement
	local anchorPoint

	if v2 then
		anchorPoint = Vector2.new(0.5, 0)
	else
		anchorPoint = Vector2.new(0, 0)
	end

	local position

	if v2 then
		position = UDim2.fromScale(0.5, 0)
	else
		position = UDim2.fromScale(0, 0)
	end

	if not v2 then
		size = UDim2.fromScale(1, 0)
	end

	local v9 = {
		Back = back,
		InputGrow = createElement3(View, { LayoutOrder = 2, tag = "fill size-0-0 auto-y" }, {
			InputContainer = createElement4(
				View,
				{
					AnchorPoint = anchorPoint,
					Position = position,
					Size = size,
					tag = "size-full-0 auto-y"
				},
				{
					Input = React.createElement(Foundation.TextInput, {
						text = props.text,
						label = "",
						placeholder = props.labels.search,
						width = UDim.new(1, 0),
						size = Enums.InputSize.Medium,
						leadingIcon = BuilderIcons.Icon.MagnifyingGlass,
						hasClearButton = true,
						textBoxRef = props.inputRef,
						onChanged = props.onChanged,
						onReturnPressed = props.onSubmit,
						testId = "--moments-search-input"
					})
				}
			)
		}),
		Cancel = 0
	}
	local cancel

	if v2 then
		cancel = React.createElement(Foundation.Button, {
			LayoutOrder = 3,
			text = props.labels.cancel,
			variant = Enums.ButtonVariant.Utility,
			size = Enums.InputSize.Medium,
			onActivated = onCancel,
			testId = "--moments-search-cancel"
		})
	end

	v9.Cancel = cancel
	local element = createElement(View, v8, {
		Header = createElement2(View, {
			LayoutOrder = 1,
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = v2,
				["padding-medium"] = not v2
			}
		}, v9),
		Body = body
	})

	if v2 then
		local createElement5 = React.createElement

		if props.showLanding then
			state = math.max(state, 296)
		end

		element = createElement5(
			MomentSearchDesktopPopover,
			{ onDismiss = onCancel, contentHeight = state, fillAvailable = false },
			element
		)
	end

	local createElement5 = React.createElement
	local focusRoot = FocusNavigationUtils.FocusRoot
	local v10 = {
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = 0,
		isAutoFocusRoot = true,
		eventMap = 0,
		eventHandlers = 0
	}
	local isFocusable

	if FFlagMomentsContextualMenuFocusNavigation then
		isFocusable = props.isFocusable
	end

	v10.isFocusable = isFocusable

	v10.eventMap = navigateBacks
	v10.eventHandlers = props.backEventHandlers

	local createElement6 = React.createElement
	local inputSink

	if not v2 then
		inputSink = React.createElement(View, {
			tag = "size-full",
			ZIndex = 1,
			onActivated = noop,
			stateLayer = { affordance = Enums.StateLayerAffordance.None }
		})
	end

	local v11 = {
		InputSink = inputSink,
		Content = React.createElement(View, {
			tag = "size-full",
			Visible = props.selectedSource == nil,
			ZIndex = 2,
			testId = "--moments-search-page-content"
		}, { Search = element }),
		Viewer = 0
	}
	local viewer

	if props.selectedSource ~= nil then
		viewer = React.createElement(View, { tag = "size-full bg-surface-0", ZIndex = 3 }, {
			Inset = React.createElement(MomentOverlayInsetContext.Context.Provider, {
				value = props.bottomInset
			}, {
				Feed = React.createElement(MomentsFeedSurface, {
					source = props.selectedSource,
					initialIndex = props.selectedIndex,
					active = props.playbackActive,
					playbackActive = props.playbackActive,
					header = header
				})
			})
		})
	end

	v11.Viewer = viewer
	return createElement5(focusRoot, v10, {
		Page = createElement6(View, {
			tag = {
				["size-full"] = true,
				["bg-surface-0"] = not v2
			},
			testId = "--moments-search"
		}, v11)
	})
end

return MomentSearchView
