local UserGameSettings = UserSettings():GetService("UserGameSettings")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Localization").Hooks.useLocalization
local fFlagAXVirtualizedFeedVerticalPadding = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/SharedFlags").FFlagAXVirtualizedFeedVerticalPadding

local fFlagAXSduiFeedBackToTopAndNavClearance = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXSduiFeedBackToTopAndNavClearance

local fFlagAXSduiFeedSkipScrollWithoutContent = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXSduiFeedSkipScrollWithoutContent
local FFlagAXFixVirtualizedFeedUpdateDepth = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/VirtualizedFeed/FFlagAXFixVirtualizedFeedUpdateDepth")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Foundation")
local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local view = Foundation.View
local loading = Foundation.Loading
local iconSize = Foundation.Enums.IconSize
local VirtualizedList = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/VirtualizedList")
local flatList = VirtualizedList.FlatList
local scrollView = VirtualizedList.ScrollView
local isFeedContentScrollable = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/VirtualizedFeed/isFeedContentScrollable")
local fFlagAXScrollTelemetryIntegration2 = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/SharedFlags").FFlagAXScrollTelemetryIntegration2
local useFlatListScrollPerformanceTracker = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceUIKit/AvatarExperienceUIKit/VirtualizedFeed/useFlatListScrollPerformanceTracker")

local v5 = { BackgroundTransparency = 1, BorderSizePixel = 0 }

local v6 = {
	Selectable = false,
	BackgroundTransparency = 1,
	ScrollBarThickness = 0,
	BorderSizePixel = 0,
	ElasticBehavior = Enum.ElasticBehavior.Always,
	ClipsDescendants = false,
	AutomaticCanvasSize = Enum.AutomaticSize.Y
}

local v7 = { backToTop = "Feature.GamePage.Action.BackToTop" }

local function getNativeScrollingFrameRef(p2)
	if p2.current ~= nil then
		local nativeScrollRef = p2.current:getNativeScrollRef()

		if nativeScrollRef ~= nil then
			return nativeScrollRef._nativeRef
		end
	end

	return nil
end

local function renderScrollViewSkippingScrollsWithoutContent(p2)
	local onScroll = p2.onScroll
	local clone = table.clone(p2)
	function clone.onScroll(instance)
		if onScroll ~= nil and instance:GetChildren()[1] ~= nil then
			onScroll(instance)
		end
	end
	return React.createElement(scrollView, clone)
end

local function VirtualizedFeedBackToTopButton(p2)
	local v8 = useLocalization(v7)

	return React.createElement(button, {
		text = p2.text or v8.backToTop,
		variant = buttonVariant.Link,
		onActivated = p2.onActivated
	})
end

local v8 = fFlagAXSduiFeedBackToTopAndNavClearance
	and "row align-x-center align-y-center size-full-0 auto-y padding-xlarge"
	or "row align-y-center align-x-center padding-xlarge"

local function VirtualizedFeedFooterLayout(p2)
	return React.createElement(view, { tag = v8 }, p2.children)
end

local function createFooterComponent(p2)
	if p2.shouldWrap then
		return (React.createElement(VirtualizedFeedFooterLayout, {}, p2.footerContent))
	end

	return p2.footerContent
end

local function VirtualizedFeed(props, ref)
	local horizontalPadding = props.horizontalPadding or 0
	local verticalPadding = fFlagAXVirtualizedFeedVerticalPadding and props.verticalPadding or 0
	local shouldWrapFooter = props.shouldWrapFooter ~= false
	local ref2 = React.useRef(nil)

	local v9 = React.useCallback(function(current)
		ref2.current = current
		local flatListRef = props.flatListRef

		if flatListRef then
			if typeof(flatListRef) == "function" then
				flatListRef(current)
			elseif typeof(flatListRef) == "table" then
				flatListRef.current = current
			end
		end
	end, { props.flatListRef })

	if fFlagAXScrollTelemetryIntegration2 then
		useFlatListScrollPerformanceTracker(props.scrollPerformanceIntervalName, ref2)
	end

	local state, setState = React.useState(false)

	local state2 = nil
	local v10 = nil

	local v11 = nil
	local state3, setState2, v12

	if fFlagAXSduiFeedBackToTopAndNavClearance and not FFlagAXFixVirtualizedFeedUpdateDepth then
		local setState3
		state2, setState3 = React.useState(0)
		v10 = setState3
		state3, setState2 = React.useState(0)
		v12 = React.useCallback(function(p2, p3)
			v10(p3)
		end, {})
	else
		setState2 = nil
	end

	if fFlagAXSduiFeedBackToTopAndNavClearance and FFlagAXFixVirtualizedFeedUpdateDepth then
		local ref3 = React.useRef(0)
		local ref4 = React.useRef(0)
		local v13 = React.useCallback(function()
			setState(isFeedContentScrollable(ref3.current, ref4.current, verticalPadding))
		end, { verticalPadding })
		v12 = React.useCallback(function(p2, current)
			ref3.current = current
			v13()
		end, { v13 })
		v11 = React.useCallback(function(current)
			ref4.current = current
			v13()
		end, { v13 })
	end

	local v13 = React.useCallback(function()
		if ref2.current then
			ref2.current:scrollToOffset({
				offset = 0,
				animated = not UserGameSettings.ReducedMotion
			})
		end
	end, {})

	if not fFlagAXSduiFeedBackToTopAndNavClearance then
		local nativeRef

		if ref2.current == nil then
			nativeRef = nil
		else
			local nativeScrollRef = ref2.current:getNativeScrollRef()

			nativeRef = if nativeScrollRef ~= nil then nativeScrollRef._nativeRef else nil
		end

		React.useEffect(function()
			local connections = {}

			local function sizeChangeHandler()
				if nativeRef == nil or nativeRef.current == nil then
					return
				end

				local current = nativeRef.current
				setState(current.AbsoluteCanvasSize.Y > current.AbsoluteWindowSize.Y)
			end

			if nativeRef and nativeRef.current then
				table.insert(
					connections,
					nativeRef.current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(sizeChangeHandler)
				)

				table.insert(
					connections,
					nativeRef.current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(sizeChangeHandler)
				)

				if nativeRef ~= nil and nativeRef.current ~= nil then
					local current = nativeRef.current
					setState(current.AbsoluteCanvasSize.Y > current.AbsoluteWindowSize.Y)
				end
			end

			return function()
				for k, connection in connections do
					connection:Disconnect()
				end
			end
		end, { nativeRef })
	end

	local v14 = nil

	if fFlagAXSduiFeedBackToTopAndNavClearance then
		if not FFlagAXFixVirtualizedFeedUpdateDepth then
			state = isFeedContentScrollable(state2 or 0, state3 or 0, verticalPadding)
		end

		local v15 = state and props.isEndOfList == true
		local v16

		if props.ListFooterComponent then
			v16 = props.ListFooterComponent
		elseif v15 then
			v16 = React.createElement(VirtualizedFeedBackToTopButton, {
				text = props.scrollToTopLabel,
				onActivated = v13
			})
		elseif props.isLoading then
			v16 = React.createElement(loading, { size = iconSize.Medium })
		end

		local endOfListBottomPadding = props.endOfListBottomPadding or 0
		local v17 = React.useMemo(function()
			if endOfListBottomPadding <= 0 then
				return nil
			end

			return {
				bottom = UDim.new(0, endOfListBottomPadding)
			}
		end, { endOfListBottomPadding })

		if v17 then
			local createElement = React.createElement
			local v21

			if v16 then
				local v22 = { footerContent = v16, shouldWrap = shouldWrapFooter }

				if v22.shouldWrap then
					v21 = React.createElement(VirtualizedFeedFooterLayout, {}, v22.footerContent)
				else
					v21 = v22.footerContent
				end
			end

			v14 = createElement(view, { tag = "size-full-0 auto-y", padding = v17 }, {
				FooterContent = v21
			})
		elseif v16 then
			local v18 = { footerContent = v16, shouldWrap = shouldWrapFooter }

			if v18.shouldWrap then
				v14 = React.createElement(VirtualizedFeedFooterLayout, {}, v18.footerContent)
			else
				v14 = v18.footerContent
			end
		end
	else
		local v15

		if props.ListFooterComponent then
			v15 = props.ListFooterComponent
		elseif props.isEndOfList and state then
			v15 = React.createElement(VirtualizedFeedBackToTopButton, {
				text = props.scrollToTopLabel,
				onActivated = v13
			})
		elseif props.isLoading then
			v15 = React.createElement(loading, { size = iconSize.Medium })
		end

		if v15 then
			local v16 = { footerContent = v15, shouldWrap = shouldWrapFooter }

			if v16.shouldWrap then
				v14 = React.createElement(VirtualizedFeedFooterLayout, {}, v16.footerContent)
			else
				v14 = v16.footerContent
			end
		end
	end

	local v15 = React.useCallback(function(p2)
		if props.onScroll then
			props.onScroll(p2.CanvasPosition.Y)
		end
	end, { props.onScroll })

	local v16 = React.useCallback(function(p2)
		if props.onContainerWidthChanged then
			props.onContainerWidthChanged(p2.AbsoluteSize.X)
		end

		if fFlagAXSduiFeedBackToTopAndNavClearance and setState2 then
			setState2(p2.AbsoluteSize.Y)
		end

		if FFlagAXFixVirtualizedFeedUpdateDepth and v11 then
			v11(p2.AbsoluteSize.Y)
		end
	end, { props.onContainerWidthChanged, v11 })

	local createElement = React.createElement
	local v18 = {}
	v18.BackgroundColor3 = props.backgroundColor
	local v19 = if props.backgroundTransparency == nil then props.backgroundColor and 0 or 1 else props.backgroundTransparency
	v18.BackgroundTransparency = v19

	v18.BorderSizePixel = 0
	v18.Size = props.Size or UDim2.new(1, 0, 1, 0)
	v18.ClipsDescendants = props.clipsDescendants == nil or props.clipsDescendants
	v18.LayoutOrder = props.LayoutOrder
	v18[React.Change.AbsoluteSize] = v16
	v18.ref = ref

	local v21 = if horizontalPadding > 0 or verticalPadding > 0 then React.createElement("UIPadding", {
		PaddingLeft = UDim.new(0, horizontalPadding),
		PaddingRight = UDim.new(0, horizontalPadding),
		PaddingTop = UDim.new(0, verticalPadding),
		PaddingBottom = UDim.new(0, verticalPadding)
	}) else nil

	local createElement2 = React.createElement
	local v23 = {
		data = props.data,
		renderItem = props.renderItem,
		windowSize = props.windowSize or 21,
		initialNumToRender = props.initialNumToRender or 8,
		maxToRenderPerBatch = props.maxToRenderPerBatch or 1,
		updateCellsBatchingPeriod = props.updateCellsBatchingPeriod or 30,
		scrollEventThrottle = props.scrollEventThrottle or 0,
		UNSTABLE_forceSiblingLayoutUpdate = true,
		ref = v9,
		contentContainerStyle = v5,
		style = v6,
		onScroll = v15,
		onContentSizeChange = 0,
		onEndReachedThreshold = 0,
		onEndReached = 0,
		showDefaultLoadingIndicators = true,
		ListHeaderComponent = 0,
		ListFooterComponent = 0,
		scrollEnabled = 0,
		renderScrollComponent = 0
	}

	if not fFlagAXSduiFeedBackToTopAndNavClearance then
		v12 = nil
	end

	v23.onContentSizeChange = v12
	v23.onEndReachedThreshold = props.onEndReachedThreshold
	v23.onEndReached = props.onEndReached

	v23.ListHeaderComponent = props.ListHeaderComponent
	v23.ListFooterComponent = v14
	v23.scrollEnabled = props.scrollEnabled
	local v24 = if fFlagAXSduiFeedSkipScrollWithoutContent and props.skipScrollWithoutContent then renderScrollViewSkippingScrollsWithoutContent else nil
	v23.renderScrollComponent = v24
	return createElement("Frame", v18, {
		UIPadding = v21,
		FeedFlatList = createElement2(flatList, v23)
	})
end

return React.forwardRef(VirtualizedFeed)
