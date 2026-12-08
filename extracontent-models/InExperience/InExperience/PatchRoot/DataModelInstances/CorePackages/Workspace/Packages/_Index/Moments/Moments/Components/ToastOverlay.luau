local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Foundation = require(parent.Foundation)
local MomentsCommon = require(parent.MomentsCommon)
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)
local SharedFlags = require(parent.SharedFlags)
local SignalsReact = require(parent.SignalsReact)

local FoundationProvider = Foundation.FoundationProvider
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local Toast = Foundation.Toast
local View = Foundation.View

local ColorMode = Foundation.Enums.ColorMode

local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useScreenSize = MomentsCommon.Hooks.useScreenSize
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useTokens = Foundation.Hooks.useTokens

local SwipeableToastContainer = require(Moments.Components.SwipeableToast.SwipeableToastContainer)
local ThumbnailToast = require(Moments.Components.ThumbnailToast)
local GetToastStore = require(Moments.Stores.GetToastStore)
require(Moments.Stores.GetToastStore.createToastStore)

local Constants = require(Moments.Constants)
local momentLayout = require(Moments.Components.Feed.Items.Moment.momentLayout)
local useScreenBottomInset = require(Moments.Hooks.useScreenBottomInset)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local FFlagMomentsEngagementToastSwipe = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsToastOverlayAboveSheets = require(Moments.Flags.FFlagMomentsToastOverlayAboveSheets)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsPostFeedback = SharedFlags.FFlagMomentsPostFeedback
local getExperienceDetailsSheetStore

if FFlagMomentsToastOverlayAboveSheets then
	getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
else
	getExperienceDetailsSheetStore = nil
end

local getCommentsSheetStore

if FFlagMomentsToastOverlayAboveSheets and FFlagMomentsComments then
	getCommentsSheetStore = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
else
	getCommentsSheetStore = nil
end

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
		return React.createElement(Snackbar_DEPRECATED, {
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

	local actions

	if entry.data.actions ~= nil then
		actions = {}

		for _, action in entry.data.actions do
			table.insert(actions, { text = action.text, onActivated = action.onActivated })
		end
	end

	local createElement = React.createElement
	local v = {
		title = entry.data.title,
		text = 0,
		actions = 0,
		LayoutOrder = 0,
		width = 0
	}
	local text

	if entry.data.text ~= "" then
		text = entry.data.text
	end

	v.text = text
	v.actions = actions
	v.LayoutOrder = entry.id
	v.width = props.toastWidth
	return createElement(Toast, v)
end

local function BottomToastStack(p)
	local v = useDeviceInsets()
	local v2 = useTokens()

	local v3 = useScreenBottomInset()

	local v4 = v3 + momentLayout.getInfoBottomGap(v2, v3, v.bottom) + v2.Padding.Large - v2.Padding.Medium

	return React.createElement(View, {
		tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			bottom = UDim.new(0, v4),
			left = UDim.new(0, v.left + v2.Padding.Large),
			right = UDim.new(0, v.right + v2.Padding.Large)
		}
	}, {
		DarkScope = React.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, {
			Stack = React.createElement(View, {
				tag = "col align-x-center gap-small size-full-0 auto-y"
			}, p.children)
		})
	})
end

local function BelowHeaderToastStack(p)
	local v = useDeviceInsets()
	local v2 = useTokens()
	local v3 = useStatusBarHeight() + v2.Size.Size_1400

	return React.createElement(View, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		ZIndex = Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, v3 + v2.Padding.Small),
			left = UDim.new(0, v.left + v2.Padding.Large),
			right = UDim.new(0, v.right + v2.Padding.Large)
		}
	}, p.children)
end

local function TopToastStack(p)
	local v = MomentsCommon.Hooks.useDeviceInsets()
	local screenGui = Foundation.Hooks.useOverlay()
	local v2 = useTokens()
	local v3

	if getExperienceDetailsSheetStore == nil then
		v3 = false
	else
		v3 = SignalsReact.useSignalState(getExperienceDetailsSheetStore(false).getIsOpen)
	end

	local v4

	if FFlagMomentsComments and getCommentsSheetStore ~= nil then
		v4 = SignalsReact.useSignalState(getCommentsSheetStore(false).getIsOpen)
	else
		v4 = false
	end

	local ref = React.useRef(false)

	if v4 or v3 then
		ref.current = true
	end

	if p.isTopShell == false or screenGui == nil then
		ref.current = false
	end

	local v5

	if p.isTopShell == false then
		v5 = false
	else
		v5 = ref.current and screenGui ~= nil
	end

	local v6

	if v5 and screenGui ~= nil then
		if screenGui:IsA("ScreenGui") then
			v6 = screenGui
		else
			v6 = screenGui:FindFirstAncestorWhichIsA("ScreenGui")
		end
	end

	local v7

	if v6 == nil then
		v7 = false
	else
		v7 = v6.ScreenInsets ~= Enum.ScreenInsets.None
	end

	local element = React.createElement(View, {
		tag = "col gap-small position-top-center anchor-top-center auto-xy",
		testId = "moments-top-toast-stack",
		ZIndex = v5 and 999 or Constants.ZIndex.Toasts,
		padding = {
			top = UDim.new(0, (v7 and 0 or v.top) + v2.Padding.Large),
			left = UDim.new(0, (v7 and 0 or v.left) + v2.Padding.Large),
			right = UDim.new(0, (v7 and 0 or v.right) + v2.Padding.Large)
		}
	}, p.children)

	if v5 and screenGui ~= nil then
		return ReactRoblox.createPortal(element, screenGui)
	end

	return element
end

local function PlacedToastStacks(props)
	local v = useDeviceInsets()
	local v2 = useTokens()

	local elements = {}

	local elements2 = {}
	local elements3 = {}
	local flag = false
	local flag2 = false
	local flag3 = false

	for _, toast in props.toasts do
		local element = React.createElement(ToastItem, {
			entry = toast,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})

		if toast.data.placement == "bottom" then
			elements3["Toast_" .. tostring(toast.id)] = element
			flag2 = true
		elseif toast.data.placement == "belowHeader" then
			elements2["Toast_" .. tostring(toast.id)] = element
			flag3 = true
		else
			elements["Toast_" .. tostring(toast.id)] = element
			flag = true
		end
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local top

	if FFlagMomentsToastOverlayAboveSheets then
		if flag then
			top = React.createElement(TopToastStack, {
				children = elements,
				isTopShell = props.isTopShell
			})
		end
	else
		top = React.createElement(View, {
			tag = "col gap-small position-top-center anchor-top-center auto-xy",
			ZIndex = Constants.ZIndex.Toasts,
			padding = {
				top = UDim.new(0, v.top + v2.Padding.Large),
				left = UDim.new(0, v.left + v2.Padding.Large),
				right = UDim.new(0, v.right + v2.Padding.Large)
			}
		}, elements)
	end

	local bottom

	if flag2 then
		bottom = React.createElement(BottomToastStack, { children = elements3 })
	end

	local belowHeader

	if flag3 then
		belowHeader = React.createElement(BelowHeaderToastStack, { children = elements2 })
	end

	return createElement(fragment, nil, { Top = top, Bottom = bottom, BelowHeader = belowHeader })
end

local function noop() end

local function SwipeToastCard(props)
	local data = props.entry.data

	if data.variant == "snackbar" then
		return React.createElement(Snackbar_DEPRECATED, { title = data.title })
	end

	local actions

	if data.actions ~= nil then
		actions = {}

		for _, action in data.actions do
			local v = { text = action.text, onActivated = 0 }
			local onActivated

			if props.isExiting then
				onActivated = noop
			else
				onActivated = action.onActivated
			end

			v.onActivated = onActivated
			table.insert(actions, v)
		end
	end

	local thumbnail = data.thumbnail

	if thumbnail ~= nil and thumbnail ~= "" then
		return React.createElement(ThumbnailToast, {
			title = data.title,
			text = data.text,
			thumbnail = thumbnail,
			actions = actions,
			width = props.toastWidth
		})
	end

	local actions2

	if actions ~= nil then
		actions2 = {}

		for _, v in actions do
			table.insert(actions2, { text = v.text, onActivated = v.onActivated })
		end
	end

	local createElement = React.createElement
	local v = { title = data.title, text = 0, actions = 0, width = 0 }
	local text

	if data.text ~= "" then
		text = data.text
	end

	v.text = text
	v.actions = actions2
	v.width = props.toastWidth
	return createElement(Toast, v)
end

local function SwipeToastLayer(props)
	local v = useTokens()
	local restTop = useStatusBarHeight() + v.Size.Size_1400 + v.Padding.Small
	local state, setState = React.useState(Vector2.zero)
	local ref = React.useRef({})
	local _, setState2 = React.useState(0)

	local idSet = {}

	for _, entry in props.entries do
		idSet[entry.id] = true
	end

	local idSet2 = {}

	for _, v2 in ref.current do
		idSet2[v2.id] = true
	end

	for _, entry in props.entries do
		if not idSet2[entry.id] then
			table.insert(ref.current, entry)
		end
	end

	local v2 = React.useCallback(function(p: number)
		local current = {}

		for _, v2 in ref.current do
			if v2.id ~= p then
				table.insert(current, v2)
			end
		end

		ref.current = current
		setState2(function(p2: number)
			return p2 + 1
		end)
	end, {})

	local v3 = React.useCallback(function(p)
		setState(p.AbsoluteSize)
	end, {})

	local children = {}

	if state.X > 0 then
		for _, entry in ref.current do
			local id = entry.id
			local isExiting = not idSet[id]
			children["Toast_" .. tostring(id)] = React.createElement(SwipeableToastContainer, {
				card = React.createElement(SwipeToastCard, {
					entry = entry,
					toastWidth = props.toastWidth,
					isExiting = isExiting
				}),
				width = props.toastWidth.Offset,
				hostSize = state,
				restTop = restTop,
				duration = entry.data.duration or 3,
				isExiting = isExiting,
				onDismiss = function()
					props.onDismiss(id)
				end,
				onExited = function()
					v2(id)
				end
			})
		end
	end

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = Constants.ZIndex.Toasts,
		[React.Change.AbsoluteSize] = v3
	}, children)
end

local function SwipeToastOverlay(props)
	local toasts = {}
	local entries = {}

	for _, toast in props.toasts do
		local v

		if toast.data.placement == "belowHeader" then
			v = entries
		else
			v = toasts
		end

		table.insert(v, toast)
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local stacks

	if #toasts > 0 then
		local createElement2 = React.createElement
		local v = {
			toasts = toasts,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth,
			isTopShell = 0
		}
		local isTopShell

		if FFlagMomentsToastOverlayAboveSheets then
			isTopShell = props.isTopShell
		end

		v.isTopShell = isTopShell
		stacks = createElement2(PlacedToastStacks, v)
	end

	return createElement(fragment, nil, {
		Stacks = stacks,
		SwipeLayer = React.createElement(SwipeToastLayer, {
			entries = entries,
			onDismiss = props.onDismiss,
			toastWidth = props.toastWidth
		})
	})
end

local function ToastOverlay(p)
	local toastStore = GetToastStore(false)
	local toasts = SignalsReact.useSignalState(toastStore.getToasts)
	local v = useDeviceInsets()
	local v2 = useScreenSize()
	local v3 = useTokens()

	local onDismiss = React.useCallback(function(p2: number)
		toastStore.dismissToast(p2)
	end, { toastStore.dismissToast })

	if FFlagMomentsEngagementToasts and FFlagMomentsEngagementToastSwipe then
		local createElement = React.createElement
		local v4 = {
			toasts = toasts,
			onDismiss = onDismiss,
			toastWidth = UDim.new(0, (math.min(400, v2.X - 40))),
			isTopShell = 0
		}
		local isTopShell

		if FFlagMomentsToastOverlayAboveSheets and p ~= nil then
			isTopShell = p.isTopShell
		end

		v4.isTopShell = isTopShell
		return createElement(SwipeToastOverlay, v4)
	else
		if #toasts == 0 then
			return nil
		end

		local udim = UDim.new(0, (math.min(400, v2.X - 40)))

		if FFlagMomentsPostFeedback or FFlagMomentsEngagementToasts then
			local createElement = React.createElement
			local isTopShell

			if FFlagMomentsToastOverlayAboveSheets and p ~= nil then
				isTopShell = p.isTopShell
			end

			return createElement(PlacedToastStacks, {
				toasts = toasts,
				onDismiss = onDismiss,
				toastWidth = udim,
				isTopShell = isTopShell
			})
		else
			local children = {}

			for _, entry in toasts do
				children["Toast_" .. tostring(entry.id)] = React.createElement(ToastItem, {
					entry = entry,
					onDismiss = onDismiss,
					toastWidth = udim
				})
			end

			if not FFlagMomentsToastOverlayAboveSheets then
				return React.createElement(View, {
					tag = "col gap-small position-top-center anchor-top-center auto-xy",
					ZIndex = Constants.ZIndex.Toasts,
					padding = {
						top = UDim.new(0, v.top + v3.Padding.Large),
						left = UDim.new(0, v.left + v3.Padding.Large),
						right = UDim.new(0, v.right + v3.Padding.Large)
					}
				}, children)
			end

			local createElement = React.createElement
			local isTopShell

			if p ~= nil then
				isTopShell = p.isTopShell
			end

			return createElement(TopToastStack, { children = children, isTopShell = isTopShell })
		end
	end
end

return ToastOverlay
