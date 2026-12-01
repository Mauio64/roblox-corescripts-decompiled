local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

local foundationProvider = Foundation.FoundationProvider
local snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local toast = Foundation.Toast
local view = Foundation.View

local colorMode = Foundation.Enums.ColorMode

local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useScreenSize = MomentsCommon.Hooks.useScreenSize
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useTokens = Foundation.Hooks.useTokens

local SwipeableToastContainer = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/SwipeableToastContainer")
local ThumbnailToast = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/ThumbnailToast")
local GetToastStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetToastStore/createToastStore")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Constants")
local momentLayout = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/momentLayout")
local useScreenBottomInset = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useScreenBottomInset")
local FFlagMomentsEngagementToasts = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToasts")
local FFlagMomentsEngagementToastSwipe = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToastSwipe")
local fFlagMomentsPostFeedback = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagMomentsPostFeedback

local function ToastItem(props)
	local entry = props.entry
	local onDismiss = props.onDismiss

	React.useEffect(function()
		local thread = task.delay(entry.data.duration or 3, function()
			onDismiss(entry.id)
		end)
		return function()
			task.cancel(thread)
		end
	end, { entry.id, entry.data.duration, onDismiss })

	if entry.data.variant == "snackbar" then
		return React.createElement(snackbar_DEPRECATED, {
			title = entry.data.title,
			LayoutOrder = entry.id
		})
	end

	local thumbnail = entry.data.thumbnail

	if thumbnail ~= nil and thumbnail ~= "" then
		return React.createElement(ThumbnailToast, {
			title = entry.data.title,
			text = entry.data.text,
			thumbnail = thumbnail,
			actions = entry.data.actions,
			LayoutOrder = entry.id,
			width = props.toastWidth
		})
	end

	local v5

	if entry.data.actions ~= nil then
		v5 = {}

		for k, action in entry.data.actions do
			table.insert(v5, { text = action.text, onActivated = action.onActivated })
		end
	end

	local createElement = React.createElement
	local v7 = {
		title = entry.data.title,
		text = 0,
		actions = 0,
		LayoutOrder = 0,
		width = 0
	}
	local v8 = if entry.data.text ~= "" then entry.data.text else nil
	v7.text = v8
	v7.actions = v5
	v7.LayoutOrder = entry.id
	v7.width = props.toastWidth
	return createElement(toast, v7)
end

local function BottomToastStack(p2)
	local v5 = useDeviceInsets()
	local v6 = useTokens()

	local v7 = useScreenBottomInset()

	local v8 = v7 + momentLayout.getInfoBottomGap(v6, v7, v5.bottom) + v6.Padding.Large - v6.Padding.Medium

	return React.createElement(view, {
		tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			bottom = UDim.new(0, v8),
			left = UDim.new(0, v5.left + v6.Padding.Large),
			right = UDim.new(0, v5.right + v6.Padding.Large)
		}
	}, {
		DarkScope = React.createElement(foundationProvider, {
			colorMode = colorMode.Dark
		}, {
			Stack = React.createElement(
				view,
				{ tag = "col align-x-center gap-small size-full-0 auto-y" },
				p2.children
			)
		})
	})
end

local function BelowHeaderToastStack(p2)
	local v5 = useDeviceInsets()
	local v6 = useTokens()
	local v7 = useStatusBarHeight() + v6.Size.Size_1400

	return React.createElement(view, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, v7 + v6.Padding.Small),
			left = UDim.new(0, v5.left + v6.Padding.Large),
			right = UDim.new(0, v5.right + v6.Padding.Large)
		}
	}, p2.children)
end

local function PlacedToastStacks(props)
	local v5 = useDeviceInsets()
	local v6 = useTokens()

	local elements = {}

	local elements2 = {}
	local elements3 = {}
	local flag = false
	local flag2 = false

	for k, toast2 in props.toasts do
		local element = React.createElement(ToastItem, {
			entry = toast2,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})

		if toast2.data.placement == "bottom" then
			elements3["Toast_" .. tostring(toast2.id)] = element
			flag = true
		elseif toast2.data.placement == "belowHeader" then
			elements2["Toast_" .. tostring(toast2.id)] = element
			flag2 = true
		else
			elements["Toast_" .. tostring(toast2.id)] = element
		end
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local v8 = {
		Top = React.createElement(view, {
			tag = "col gap-small position-top-center anchor-top-center auto-xy",
			ZIndex = Constants.ZIndex.Toasts,
			padding = {
				top = UDim.new(0, v5.top + v6.Padding.Large),
				left = UDim.new(0, v5.left + v6.Padding.Large),
				right = UDim.new(0, v5.right + v6.Padding.Large)
			}
		}, elements),
		Bottom = 0,
		BelowHeader = 0
	}

	local v9 = if flag then React.createElement(BottomToastStack, {
		children = elements3
	}) else nil
	v8.Bottom = v9

	local v10 = if flag2 then React.createElement(BelowHeaderToastStack, {
		children = elements2
	}) else nil
	v8.BelowHeader = v10
	return createElement(fragment, nil, v8)
end

local function noop() end

local function SwipeToastCard(props)
	local data = props.entry.data

	if data.variant == "snackbar" then
		return React.createElement(snackbar_DEPRECATED, { title = data.title })
	end

	local v5

	if data.actions ~= nil then
		v5 = {}

		for k, action in data.actions do
			local v6 = { text = action.text, onActivated = 0 }
			local v7 = if props.isExiting then noop else action.onActivated
			v6.onActivated = v7
			table.insert(v5, v6)
		end
	end

	local thumbnail = data.thumbnail

	if thumbnail ~= nil and thumbnail ~= "" then
		return React.createElement(ThumbnailToast, {
			title = data.title,
			text = data.text,
			thumbnail = thumbnail,
			actions = v5,
			width = props.toastWidth
		})
	end

	local v6

	if v5 ~= nil then
		v6 = {}

		for k, v7 in v5 do
			table.insert(v6, { text = v7.text, onActivated = v7.onActivated })
		end
	end

	local createElement = React.createElement
	local v8 = { title = data.title, text = 0, actions = 0, width = 0 }
	local v9 = if data.text ~= "" then data.text else nil
	v8.text = v9
	v8.actions = v6
	v8.width = props.toastWidth
	return createElement(toast, v8)
end

local function SwipeToastLayer(props)
	local v5 = useTokens()
	local v6 = useStatusBarHeight() + v5.Size.Size_1400 + v5.Padding.Small
	local state, setState = React.useState(Vector2.zero)
	local ref = React.useRef({})
	local state2, setState2 = React.useState(0)

	local idSet = {}

	for k, entry in props.entries do
		idSet[entry.id] = true
	end

	local idSet2 = {}

	for k, v7 in ref.current do
		idSet2[v7.id] = true
	end

	for k, entry in props.entries do
		if not idSet2[entry.id] then
			table.insert(ref.current, entry)
		end
	end

	local v7 = React.useCallback(function(p2)
		local v8 = {}

		for k, v9 in ref.current do
			if v9.id ~= p2 then
				table.insert(v8, v9)
			end
		end

		ref.current = v8
		setState2(function(p3)
			return p3 + 1
		end)
	end, {})

	local v8 = React.useCallback(function(p2)
		setState(p2.AbsoluteSize)
	end, {})

	local children = {}

	if state.X > 0 then
		for k, v9 in ref.current do
			local id = v9.id
			local v10 = not idSet[id]
			children["Toast_" .. tostring(id)] = React.createElement(SwipeableToastContainer, {
				card = React.createElement(SwipeToastCard, {
					entry = v9,
					toastWidth = props.toastWidth,
					isExiting = v10
				}),
				width = props.toastWidth.Offset,
				hostSize = state,
				restTop = v6,
				duration = v9.data.duration or 3,
				isExiting = v10,
				onDismiss = function()
					props.onDismiss(id)
				end,
				onExited = function()
					v7(id)
				end
			})
		end
	end

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = Constants.ZIndex.Toasts,
		[React.Change.AbsoluteSize] = v8
	}, children)
end

local function SwipeToastOverlay(props)
	local v5 = {}
	local v6 = {}

	for k, toast2 in props.toasts do
		local v7 = if toast2.data.placement == "belowHeader" then v6 else v5
		table.insert(v7, toast2)
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local v9 = if #v5 > 0 then React.createElement(PlacedToastStacks, {
		toasts = v5,
		onDismiss = props.onDismiss,
		toastWidth = props.toastWidth
	}) else nil
	return createElement(fragment, nil, {
		Stacks = v9,
		SwipeLayer = React.createElement(SwipeToastLayer, {
			entries = v6,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})
	})
end

local function ToastOverlay()
	local v5 = GetToastStore(false)
	local v6 = SignalsReact.useSignalState(v5.getToasts)
	local v7 = useDeviceInsets()
	local v8 = useScreenSize()
	local v9 = useTokens()

	local v10 = React.useCallback(function(p2)
		v5.dismissToast(p2)
	end, { v5.dismissToast })

	if FFlagMomentsEngagementToasts and FFlagMomentsEngagementToastSwipe then
		return React.createElement(SwipeToastOverlay, {
			toasts = v6,
			onDismiss = v10,
			toastWidth = UDim.new(0, (math.min(400, v8.X - 40)))
		})
	end

	if #v6 == 0 then
		return nil
	end

	local udim = UDim.new(0, (math.min(400, v8.X - 40)))

	if fFlagMomentsPostFeedback or FFlagMomentsEngagementToasts then
		return React.createElement(PlacedToastStacks, {
			toasts = v6,
			onDismiss = v10,
			toastWidth = udim
		})
	end

	local children = {}

	for k, v11 in v6 do
		children["Toast_" .. tostring(v11.id)] = React.createElement(ToastItem, {
			entry = v11,
			onDismiss = v10,
			toastWidth = udim
		})
	end

	return React.createElement(view, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, v7.top + v9.Padding.Large),
			left = UDim.new(0, v7.left + v9.Padding.Large),
			right = UDim.new(0, v7.right + v9.Padding.Large)
		}
	}, children)
end

return ToastOverlay
