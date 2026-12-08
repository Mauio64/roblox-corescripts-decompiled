local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactOtter")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/FocusNavigationUtils")
require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactFocusNavigation")
local MomentSearchTileView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchTileView")
local MomentSearchDesktopPopover = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchDesktopPopover")
local MomentSearchRecommendationsSwimlane = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchRecommendationsSwimlane")
local MomentSearchExperienceCaption = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchExperienceCaption")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local MomentsFeedSurface = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentsFeedSurface")
local MomentsBackHeader = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentsBackHeader")
local MomentOverlayInsetContext = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/MomentOverlayInsetContext")
local FFlagMomentsContextualMenuFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsContextualMenuFocusNavigation")

local view = Foundation.View
local text = Foundation.Text
local scrollView = Foundation.ScrollView
local enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences

local v5 = { dampingRatio = 1, frequency = 4 }

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
}

local function noop() end

local function MomentSearchView(props)
	local v6 = props.presentation == "popover"
	local onCancel = props.onCancel or props.onBack
	local reducedMotion = usePreferences().reducedMotion
	local state, setState = React.useState(0)

	local v7, v8 = ReactOtter.useAnimatedBinding(v6 and 0 or 1)
	React.useEffect(function()
		if not v6 then
			v8(ReactOtter.instant(1))
		elseif reducedMotion then
			v8(ReactOtter.instant(1))
		else
			v8(ReactOtter.spring(1, v5))
		end
	end, { v6, reducedMotion, v8 })

	local v9 = v7:map(function(p2)
		return UDim2.new(p2, 400 * (1 - p2), 0, 0)
	end)

	local children = {}

	for k, recommendation in props.recommendations do
		children[recommendation.id] = React.createElement(
			view,
			{
				LayoutOrder = k,
				Size = UDim2.fromOffset(110, 194),
				tag = "col gap-small"
			},
			{
				Tile = React.createElement(view, {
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

	local v10 = props.status == "error"
	local v11 = props.status == "ready" and #props.results == 0 and not props.hasMore

	local showLanding = props.showLanding
	local children3 = {}

	if showLanding and #props.recommendations == 0 then
		for i = 1, 5 do
			children3[`placeholder-{i}`] = React.createElement(
				view,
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

	local v12

	if props.selectedSource ~= nil then
		v12 = React.createElement(MomentsBackHeader, { onBack = props.onCloseViewer })
	end

	local v14

	if showLanding then
		local createElement = React.createElement
		local v16 = {
			LayoutOrder = 1,
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = v6,
				["padding-medium"] = not v6
			},
			onActivated = 0,
			testId = "--moments-search-recommended"
		}

		local v17 = if #props.recommendations > 0 then props.onOpenRecommendations else nil
		v16.onActivated = v17

		local v18 = {
			Title = React.createElement(text, {
				LayoutOrder = 1,
				Text = props.labels.recommended,
				tag = "auto-xy text-heading-small content-emphasis"
			}),
			Chevron = 0
		}

		local v19 = if #props.recommendations > 0 then React.createElement(Foundation.Icon, {
			LayoutOrder = 2,
			name = BuilderIcons.Icon.ChevronSmallRight,
			size = enums.IconSize.Small
		}) else nil
		v18.Chevron = v19
		v14 = createElement(view, v16, v18)
	end

	local v15

	if showLanding then
		local createElement = React.createElement
		local v17 = { LayoutOrder = 2, gap = props.gap }

		if #props.recommendations > 0 then
			children3 = children
		end

		v15 = createElement(MomentSearchRecommendationsSwimlane, v17, children3)
	end

	local v16 = if props.status ~= "idle" then React.createElement(
		view,
		{
			LayoutOrder = 3,
			tag = "size-full-0 auto-y",
			testId = "--moments-search-results"
		},
		children2
	) else nil
	local v17

	if v10 or v11 then
		local createElement = React.createElement

		local createElement2 = React.createElement

		local v23 = if v10 then props.labels.error else props.labels.empty
		local v20 = {
			Title = createElement2(text, {
				LayoutOrder = 1,
				Text = v23,
				tag = "size-full-0 auto-y text-title-medium text-wrap content-emphasis"
			}),
			Retry = 0
		}

		local v24 = if v10 then React.createElement(Foundation.Button, {
			LayoutOrder = 2,
			text = props.labels.retry,
			onActivated = props.onRetry,
			testId = "--moments-search-retry"
		}) else nil
		v20.Retry = v24
		v17 = createElement(
			view,
			{
				LayoutOrder = 4,
				tag = "col align-x-center gap-medium size-full-0 auto-y padding-xlarge"
			},
			v20
		)
	end

	local v18 = if props.hasMore and not v10 then React.createElement(
		view,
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
	) else nil
	local v13 = {
		RecommendedTitle = v14,
		Recommendations = v15,
		Grid = v16,
		Message = v17,
		More = v18
	}
	local v19

	if v6 then
		v19 = React.createElement(
			view,
			{
				LayoutOrder = 2,
				tag = "col size-full-0 auto-y",
				testId = "--moments-search-scroll"
			},
			v13
		)
	else
		v19 = React.createElement(scrollView, {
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
		}, v13)
	end

	local createElement = React.createElement
	local v21 = {
		tag = {
			["col size-full-0 auto-y"] = v6,
			["col size-full"] = not v6
		},
		padding = props.padding,
		onAbsoluteSizeChanged = v6 and function(p2)
			setState(p2.AbsoluteSize.Y)
		end or nil,
		testId = "--moments-search-content"
	}

	local createElement2 = React.createElement

	local v26 = if not v6 then React.createElement(Foundation.IconButton, {
		LayoutOrder = 1,
		icon = BuilderIcons.Icon.ChevronLargeLeft,
		onActivated = props.onBack,
		testId = "--moments-search-back"
	}) else nil

	local createElement3 = React.createElement

	local createElement4 = React.createElement
	local v32 = if v6 then Vector2.new(0.5, 0) else Vector2.new(0, 0)
	local v33 = if v6 then UDim2.fromScale(0.5, 0) else UDim2.fromScale(0, 0)

	if not v6 then
		v9 = UDim2.fromScale(1, 0)
	end

	local v25 = {
		Back = v26,
		InputGrow = createElement3(view, {
			LayoutOrder = 2,
			tag = "fill size-0-0 auto-y"
		}, {
			InputContainer = createElement4(
				view,
				{
					AnchorPoint = v32,
					Position = v33,
					Size = v9,
					tag = "size-full-0 auto-y"
				},
				{
					Input = React.createElement(Foundation.TextInput, {
						text = props.text,
						label = "",
						placeholder = props.labels.search,
						width = UDim.new(1, 0),
						size = enums.InputSize.Medium,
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

	local v34 = if v6 then React.createElement(Foundation.Button, {
		LayoutOrder = 3,
		text = props.labels.cancel,
		variant = enums.ButtonVariant.Utility,
		size = enums.InputSize.Medium,
		onActivated = onCancel,
		testId = "--moments-search-cancel"
	}) else nil
	v25.Cancel = v34
	local element = createElement(view, v21, {
		Header = createElement2(view, {
			LayoutOrder = 1,
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = v6,
				["padding-medium"] = not v6
			}
		}, v25),
		Body = v19
	})

	if v6 then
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
	local v35 = {
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = 0,
		isAutoFocusRoot = true,
		eventMap = 0,
		eventHandlers = 0
	}
	local v36 = if FFlagMomentsContextualMenuFocusNavigation then props.isFocusable else nil
	v35.isFocusable = v36

	v35.eventMap = navigateBacks
	v35.eventHandlers = props.backEventHandlers

	local createElement6 = React.createElement

	local v41 = if not v6 then React.createElement(view, {
		tag = "size-full",
		ZIndex = 1,
		onActivated = noop,
		stateLayer = { affordance = enums.StateLayerAffordance.None }
	}) else nil
	local v40 = {
		InputSink = v41,
		Content = React.createElement(view, {
			tag = "size-full",
			Visible = props.selectedSource == nil,
			ZIndex = 2,
			testId = "--moments-search-page-content"
		}, { Search = element }),
		Viewer = 0
	}

	local v42 = if props.selectedSource ~= nil then React.createElement(
		view,
		{ tag = "size-full bg-surface-0", ZIndex = 3 },
		{
			Inset = React.createElement(MomentOverlayInsetContext.Context.Provider, {
				value = props.bottomInset
			}, {
				Feed = React.createElement(MomentsFeedSurface, {
					source = props.selectedSource,
					initialIndex = props.selectedIndex,
					active = props.playbackActive,
					playbackActive = props.playbackActive,
					header = v12
				})
			})
		}
	) else nil
	v40.Viewer = v42
	return createElement5(focusRoot, v35, {
		Page = createElement6(view, {
			tag = {
				["size-full"] = true,
				["bg-surface-0"] = not v6
			},
			testId = "--moments-search"
		}, v40)
	})
end

return MomentSearchView
