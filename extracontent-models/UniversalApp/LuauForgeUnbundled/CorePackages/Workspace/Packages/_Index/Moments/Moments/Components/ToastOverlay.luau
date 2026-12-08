local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactRoblox")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")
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
local FFlagMomentsToastOverlayAboveSheets = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsToastOverlayAboveSheets")
local fFlagMomentsComments = SharedFlags.FFlagMomentsComments
local fFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback

local v5 = if FFlagMomentsToastOverlayAboveSheets then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/ExperienceDetailsSheet/Sheet/getExperienceDetailsSheetStore") else nil

local v6 = if FFlagMomentsToastOverlayAboveSheets and fFlagMomentsComments then require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/Sheet/getCommentsSheetStore") else nil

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

	local v7

	if entry.data.actions ~= nil then
		v7 = {}

		for k, action in entry.data.actions do
			table.insert(v7, { text = action.text, onActivated = action.onActivated })
		end
	end

	local createElement = React.createElement
	local v9 = {
		title = entry.data.title,
		text = 0,
		actions = 0,
		LayoutOrder = 0,
		width = 0
	}
	local v10 = if entry.data.text ~= "" then entry.data.text else nil
	v9.text = v10
	v9.actions = v7
	v9.LayoutOrder = entry.id
	v9.width = props.toastWidth
	return createElement(toast, v9)
end

local function BottomToastStack(p2)
	local v7 = useDeviceInsets()
	local v8 = useTokens()

	local v9 = useScreenBottomInset()

	local v10 = v9 + momentLayout.getInfoBottomGap(v8, v9, v7.bottom) + v8.Padding.Large - v8.Padding.Medium

	return React.createElement(view, {
		tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			bottom = UDim.new(0, v10),
			left = UDim.new(0, v7.left + v8.Padding.Large),
			right = UDim.new(0, v7.right + v8.Padding.Large)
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
	local v7 = useDeviceInsets()
	local v8 = useTokens()
	local v9 = useStatusBarHeight() + v8.Size.Size_1400

	return React.createElement(view, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, v9 + v8.Padding.Small),
			left = UDim.new(0, v7.left + v8.Padding.Large),
			right = UDim.new(0, v7.right + v8.Padding.Large)
		}
	}, p2.children)
end

local function TopToastStack(p2)
	local v7 = MomentsCommon.Hooks.useDeviceInsets()
	local screenGui = Foundation.Hooks.useOverlay()
	local v8 = useTokens()

	local v9 = not (v5 == nil) and SignalsReact.useSignalState(v5(false).getIsOpen)
	local v10

	if fFlagMomentsComments and v6 ~= nil then
		v10 = SignalsReact.useSignalState(v6(false).getIsOpen)
	else
		v10 = false
	end

	local ref = React.useRef(false)

	if v10 or v9 then
		ref.current = true
	end

	if p2.isTopShell == false or screenGui == nil then
		ref.current = false
	end

	local v11 = not (p2.isTopShell == false) and (ref.current and screenGui ~= nil)
	local v12

	if v11 and screenGui ~= nil then
		if screenGui:IsA("ScreenGui") then
			v12 = screenGui
		else
			v12 = screenGui:FindFirstAncestorWhichIsA("ScreenGui")
		end
	end

	local v13 = not (v12 == nil) and v12.ScreenInsets ~= Enum.ScreenInsets.None

	local element = React.createElement(view, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		testId = "moments-top-toast-stack",
		ZIndex = v11 and 999 or Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, (v13 and 0 or v7.top) + v8.Padding.Large),
			left = UDim.new(0, (v13 and 0 or v7.left) + v8.Padding.Large),
			right = UDim.new(0, (v13 and 0 or v7.right) + v8.Padding.Large)
		}
	}, p2.children)

	if v11 and screenGui ~= nil then
		return ReactRoblox.createPortal(element, screenGui)
	end

	return element
end

local function PlacedToastStacks(props)
	local v7 = useDeviceInsets()
	local v8 = useTokens()

	local elements = {}

	local elements2 = {}
	local elements3 = {}
	local flag = false
	local flag2 = false
	local flag3 = false

	for k, toast2 in props.toasts do
		local element = React.createElement(ToastItem, {
			entry = toast2,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})

		if toast2.data.placement == "bottom" then
			elements3["Toast_" .. tostring(toast2.id)] = element
			flag2 = true
		elseif toast2.data.placement == "belowHeader" then
			elements2["Toast_" .. tostring(toast2.id)] = element
			flag3 = true
		else
			elements["Toast_" .. tostring(toast2.id)] = element
			flag = true
		end
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local v11

	if FFlagMomentsToastOverlayAboveSheets then
		if flag then
			v11 = React.createElement(TopToastStack, {
				children = elements,
				isTopShell = props.isTopShell
			})
		end
	else
		v11 = React.createElement(view, {
			tag = "col gap-small position-top-center anchor-top-center auto-xy",
			ZIndex = Constants.ZIndex.Toasts,
			padding = {
				top = UDim.new(0, v7.top + v8.Padding.Large),
				left = UDim.new(0, v7.left + v8.Padding.Large),
				right = UDim.new(0, v7.right + v8.Padding.Large)
			}
		}, elements)
	end

	local v12 = if flag2 then React.createElement(BottomToastStack, {
		children = elements3
	}) else nil

	local v13 = if flag3 then React.createElement(BelowHeaderToastStack, {
		children = elements2
	}) else nil
	return createElement(fragment, nil, { Top = v11, Bottom = v12, BelowHeader = v13 })
end

local function noop() end

local function SwipeToastCard(props)
	local data = props.entry.data

	if data.variant == "snackbar" then
		return React.createElement(snackbar_DEPRECATED, { title = data.title })
	end

	local v7

	if data.actions ~= nil then
		v7 = {}

		for k, action in data.actions do
			local v8 = { text = action.text, onActivated = 0 }
			local v9 = if props.isExiting then noop else action.onActivated
			v8.onActivated = v9
			table.insert(v7, v8)
		end
	end

	local thumbnail = data.thumbnail

	if thumbnail ~= nil and thumbnail ~= "" then
		return React.createElement(ThumbnailToast, {
			title = data.title,
			text = data.text,
			thumbnail = thumbnail,
			actions = v7,
			width = props.toastWidth
		})
	end

	local v8

	if v7 ~= nil then
		v8 = {}

		for k, v9 in v7 do
			table.insert(v8, { text = v9.text, onActivated = v9.onActivated })
		end
	end

	local createElement = React.createElement
	local v10 = { title = data.title, text = 0, actions = 0, width = 0 }
	local v11 = if data.text ~= "" then data.text else nil
	v10.text = v11
	v10.actions = v8
	v10.width = props.toastWidth
	return createElement(toast, v10)
end

local function SwipeToastLayer(props)
	local v7 = useTokens()
	local v8 = useStatusBarHeight() + v7.Size.Size_1400 + v7.Padding.Small
	local state, setState = React.useState(Vector2.zero)
	local ref = React.useRef({})
	local state2, setState2 = React.useState(0)

	local idSet = {}

	for k, entry in props.entries do
		idSet[entry.id] = true
	end

	local idSet2 = {}

	for k, v9 in ref.current do
		idSet2[v9.id] = true
	end

	for k, entry in props.entries do
		if not idSet2[entry.id] then
			table.insert(ref.current, entry)
		end
	end

	local v9 = React.useCallback(function(p2)
		local v10 = {}

		for k, v11 in ref.current do
			if v11.id ~= p2 then
				table.insert(v10, v11)
			end
		end

		ref.current = v10
		setState2(function(p3)
			return p3 + 1
		end)
	end, {})

	local v10 = React.useCallback(function(p2)
		setState(p2.AbsoluteSize)
	end, {})

	local children = {}

	if state.X > 0 then
		for k, v11 in ref.current do
			local id = v11.id
			local v12 = not idSet[id]
			children["Toast_" .. tostring(id)] = React.createElement(SwipeableToastContainer, {
				card = React.createElement(SwipeToastCard, {
					entry = v11,
					toastWidth = props.toastWidth,
					isExiting = v12
				}),
				width = props.toastWidth.Offset,
				hostSize = state,
				restTop = v8,
				duration = v11.data.duration or 3,
				isExiting = v12,
				onDismiss = function()
					props.onDismiss(id)
				end,
				onExited = function()
					v9(id)
				end
			})
		end
	end

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = Constants.ZIndex.Toasts,
		[React.Change.AbsoluteSize] = v10
	}, children)
end

local function SwipeToastOverlay(props)
	local v7 = {}
	local v8 = {}

	for k, toast2 in props.toasts do
		local v9 = if toast2.data.placement == "belowHeader" then v8 else v7
		table.insert(v9, toast2)
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local v11

	if #v7 > 0 then
		local createElement2 = React.createElement
		local v13 = {
			toasts = v7,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth,
			isTopShell = 0
		}
		local v14 = if FFlagMomentsToastOverlayAboveSheets then props.isTopShell else nil
		v13.isTopShell = v14
		v11 = createElement2(PlacedToastStacks, v13)
	end

	return createElement(fragment, nil, {
		Stacks = v11,
		SwipeLayer = React.createElement(SwipeToastLayer, {
			entries = v8,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})
	})
end

local function ToastOverlay(p2)
	local v7 = GetToastStore(false)
	local v8 = SignalsReact.useSignalState(v7.getToasts)
	local v9 = useDeviceInsets()
	local v10 = useScreenSize()
	local v11 = useTokens()

	local v12 = React.useCallback(function(p3)
		v7.dismissToast(p3)
	end, { v7.dismissToast })

	if FFlagMomentsEngagementToasts and FFlagMomentsEngagementToastSwipe then
		local createElement = React.createElement
		local v14 = {
			toasts = v8,
			onDismiss = v12,
			toastWidth = UDim.new(0, (math.min(400, v10.X - 40))),
			isTopShell = 0
		}
		local v15 = if FFlagMomentsToastOverlayAboveSheets and p2 ~= nil then p2.isTopShell else nil
		v14.isTopShell = v15
		return createElement(SwipeToastOverlay, v14)
	else
		if #v8 == 0 then
			return nil
		end

		local udim = UDim.new(0, (math.min(400, v10.X - 40)))

		if fFlagMomentsPostFeedback or FFlagMomentsEngagementToasts then
			local createElement = React.createElement

			local v15 = if FFlagMomentsToastOverlayAboveSheets and p2 ~= nil then p2.isTopShell else nil
			return createElement(PlacedToastStacks, {
				toasts = v8,
				onDismiss = v12,
				toastWidth = udim,
				isTopShell = v15
			})
		else
			local children = {}

			for k, v13 in v8 do
				children["Toast_" .. tostring(v13.id)] = React.createElement(ToastItem, {
					entry = v13,
					onDismiss = v12,
					toastWidth = udim
				})
			end

			if not FFlagMomentsToastOverlayAboveSheets then
				return React.createElement(view, {
					tag = "col gap-small position-top-center anchor-top-center auto-xy",
					ZIndex = Constants.ZIndex.Toasts,
					padding = {
						top = UDim.new(0, v9.top + v11.Padding.Large),
						left = UDim.new(0, v9.left + v11.Padding.Large),
						right = UDim.new(0, v9.right + v11.Padding.Large)
					}
				}, children)
			end

			local createElement = React.createElement

			local v15 = if p2 ~= nil then p2.isTopShell else nil
			return createElement(TopToastStack, {
				children = children,
				isTopShell = v15
			})
		end
	end
end

return ToastOverlay
