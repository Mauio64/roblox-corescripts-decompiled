local drawer = script:FindFirstAncestor("Drawer")
local UserInputService = game:GetService("UserInputService")
local parent = drawer.Parent
local React = require(parent.React)
local ReactIs = require(parent.ReactIs)
local Foundation = require(parent.Foundation)
local ReactOtter = require(parent.ReactOtter)
local Signals = require(parent.Signals)
local GetDrawerVisibleStore = require(script.Parent.Parent.Stores.GetDrawerVisibleStore)
local useSetDrawerVisible = require(script.Parent.Parent.Hooks.useSetDrawerVisible)
local useSetDrawerShouldMount = require(script.Parent.Parent.Hooks.useSetDrawerShouldMount)
local useSetDrawerAnimating = require(script.Parent.Parent.Hooks.useSetDrawerAnimating)
local Scrim = require(script.Parent.Scrim)
local Constants = require(script.Parent.Parent.Constants)
require(script.Parent.Parent.Types)
local Enum2 = require(script.Parent.Parent.Enum)
local DrawerPanelStatus = Enum2.DrawerPanelStatus

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableDrawerFocusNav = SharedFlags.FFlagEnableDrawerFocusNav
local FFlagEnableDrawerAnimatingHook = SharedFlags.FFlagEnableDrawerAnimatingHook
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local v = FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets
local Flags = require(drawer.Flags)
local FFlagFixDrawerNavigateBackWhileClosing = Flags.FFlagFixDrawerNavigateBackWhileClosing
local focusNavigableSurfaceWrapper, focusNavigableSurfaceIdentifierEnum, focusNavigationEventNameEnum, InputHandlers

if FFlagEnableDrawerFocusNav then
	local FocusNavigationUtils = require(parent.FocusNavigationUtils)
	focusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
	focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
	focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
	InputHandlers = require(parent.InputHandlers)
else
	focusNavigationEventNameEnum = nil
	InputHandlers = nil
	focusNavigableSurfaceWrapper = nil
	focusNavigableSurfaceIdentifierEnum = nil
end

local function fn(props)
	local v2 = useSetDrawerVisible()
	local v3 = useSetDrawerShouldMount()

	local fn2 = not FFlagEnableDrawerAnimatingHook and function(_: boolean) end or useSetDrawerAnimating()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local v4, v5 = React.useBinding(DrawerPanelStatus.Scrollable)
	local v6 = React.useMemo(function()
		return v4:map(function(p): boolean
			return p == DrawerPanelStatus.Scrollable
		end)
	end, {})

	local zIndex = React.useMemo(function()
		return v4:map(function(p): number
			return if p == DrawerPanelStatus.Movable then 3 else 1
		end)
	end, {})
	local backgroundColor

	if FFlagEnableDrawerFocusNav then
		backgroundColor = React.useMemo(function()
			local backgroundStyle = props.backgroundStyle

			if backgroundStyle == nil then
				return nil
			end

			if ReactIs.isBinding(backgroundStyle) then
				return backgroundStyle:map(function(p)
					return p.Color3
				end)
			end

			return backgroundStyle.Color3
		end, { props.backgroundStyle })
	end

	local backgroundTransparency

	if FFlagEnableDrawerFocusNav then
		backgroundTransparency = React.useMemo(function()
			local backgroundStyle = props.backgroundStyle

			if backgroundStyle == nil then
				return nil
			end

			if ReactIs.isBinding(backgroundStyle) then
				return backgroundStyle:map(function(p)
					return p.Transparency
				end)
			end

			return backgroundStyle.Transparency
		end, { props.backgroundStyle })
	end

	local topOffset = props.topOffset or 0
	local bottomOffset = props.bottomOffset or 0
	local leftOffset = props.leftOffset or 0
	local deviceSafeInsets

	if FFlagFixOverlayTopInsetForDeviceSafeInsets then
		deviceSafeInsets = props.deviceSafeInsets
	end

	local clipsDescendants = v and props.allowOutsideInteraction == true
	local current2 = props.menuWidth + leftOffset
	local ref3 = React.useRef(false)

	local v7 = React.useCallback(function(p)
		if FFlagEnableDrawerAnimatingHook then
			fn2(false)
		end

		if v4:getValue() == DrawerPanelStatus.Closing then
			v5(DrawerPanelStatus.Scrollable)
		end

		if p == -current2 then
			v3(false)
		end
	end, (v or FFlagEnableDrawerAnimatingHook) and { current2, fn2, v3 } or {})

	local menuPosX, v8 = ReactOtter.useAnimatedBinding(-current2, v7)

	local ref4 = React.useRef(current2)
	ref4.current = current2

	local ref5 = React.useRef(nil)
	local v9, v10 = ReactOtter.useAnimatedBinding(1)
	local v11

	if v then
		v11 = React.useCallback(function(p): boolean
			local current = ref5.current

			if current == nil then
				return false
			end

			local position = p.Position
			local absolutePosition = current.AbsolutePosition
			local absoluteSize = current.AbsoluteSize
			return position.X >= absolutePosition.X
				and position.X <= absolutePosition.X + absoluteSize.X
				and position.Y >= absolutePosition.Y
				and position.Y <= absolutePosition.Y + absoluteSize.Y
		end, {})
	else
		v11 = nil
	end

	local useCallback = React.useCallback
	local function fn3(source)
		v2(false)
		v5(DrawerPanelStatus.Closing)

		if props.onDrawerClosedAnalytics then
			props.onDrawerClosedAnalytics({ source = source })
		end
	end

	local v12

	if v then
		v12 = { props.onDrawerClosedAnalytics, v2 }
	else
		v12 = { props.onDrawerClosedAnalytics }
	end

	local v13 = useCallback(fn3, v12)

	local v14 = React.useCallback(function(p)
		if not ref3.current or v4:getValue() == DrawerPanelStatus.Closing or clipsDescendants and not v11(p) then
			return
		end

		ref.current = p.Position
		ref2.current = DateTime.now().UnixTimestampMillis
		v5(DrawerPanelStatus.Static)
	end, v and { clipsDescendants, v11 } or {})

	local v15 = React.useCallback(function(p)
		if
			ref3.current
			and ref.current ~= nil
			and ref2.current ~= nil
			and v4:getValue() == DrawerPanelStatus.Movable
		then
			local v15 = ref.current.X - p.Position.X

			if ref4.current * Constants.DRAWER_SWIPE_THRESHOLD_PERCENT <= v15 then
				v13("swipe")
			elseif v15 > 0 then
				local v16 = (DateTime.now().UnixTimestampMillis - ref2.current) / 1000

				if v16 > 0.01 and v15 / v16 >= Constants.DRAWER_VELOCITY_THRESHOLD then
					v13("swipe")
				end
			end

			if v4:getValue() ~= DrawerPanelStatus.Closing then
				if FFlagEnableDrawerAnimatingHook then
					fn2(true)
				end

				v8(ReactOtter.ease(0, Constants.DRAWER_ANIM_SETTINGS))
				v5(DrawerPanelStatus.Scrollable)
			end

			ref.current = nil
			ref2.current = nil
			return
		end

		ref.current = nil
		ref2.current = nil
	end, FFlagEnableDrawerAnimatingHook and { v13, fn2 } or {})

	local v16 = React.useCallback(function(p)
		if not ref3.current or (ref.current == nil or v4:getValue() == DrawerPanelStatus.Closing) then
			return
		end

		local v16 = p.Position.X - ref.current.X

		if v4:getValue() == DrawerPanelStatus.Static then
			local v17 = p.Position.Y - ref.current.Y

			if math.abs(v16) > math.abs(v17) then
				v5(DrawerPanelStatus.Movable)
			else
				v5(DrawerPanelStatus.Scrollable)
			end
		end

		if v4:getValue() == DrawerPanelStatus.Movable and v16 < 0 then
			v8((ReactOtter.instant(v16)))
		end

		if p.Position.X > ref.current.X then
			ref.current = p.Position
		end
	end, {})

	React.useEffect(function()
		local getDrawerVisible = GetDrawerVisibleStore(false).getDrawerVisible
		return Signals.createEffect(function(p)
			local drawerVisible = getDrawerVisible(p)
			ref3.current = drawerVisible

			local v17 = drawerVisible and 0 or -ref4.current

			if FFlagEnableDrawerAnimatingHook then
				fn2(true)
			end

			v8(ReactOtter.ease(v17, Constants.DRAWER_ANIM_SETTINGS))

			if not v then
				local v18 = not drawerVisible and 1 or Constants.SCRIM_TRANSPARENCY
				v10(ReactOtter.ease(v18, Constants.DRAWER_ANIM_SETTINGS))
			end
		end)
	end, FFlagEnableDrawerAnimatingHook and { fn2 } or {})

	if v then
		React.useEffect(function()
			local getDrawerVisible = GetDrawerVisibleStore(false).getDrawerVisible
			return Signals.createEffect(function(p)
				local v17 = (not getDrawerVisible(p) or clipsDescendants) and 1 or Constants.SCRIM_TRANSPARENCY

				v10(ReactOtter.ease(v17, Constants.DRAWER_ANIM_SETTINGS))
			end)
		end, { clipsDescendants })
	end

	React.useEffect(function()
		if v and not ref3.current and menuPosX:getValue() ~= -current2 then
			v8((ReactOtter.instant(-current2)))
		end
	end, { current2 })

	React.useEffect(function()
		local touchStartedConnection = UserInputService.TouchStarted:Connect(v14)
		local touchEndedConnection = UserInputService.TouchEnded:Connect(v15)
		local touchMovedConnection = UserInputService.TouchMoved:Connect(v16)
		return function()
			touchStartedConnection:Disconnect()
			touchEndedConnection:Disconnect()
			touchMovedConnection:Disconnect()
		end
	end, v and { v15, v16, v14 } or {})

	local onActivated = React.useCallback(function()
		if v4:getValue() == DrawerPanelStatus.Closing then
			return
		end

		if v4:getValue() ~= DrawerPanelStatus.Movable then
			v13("shield")
		end
	end, { v4, v13 })
	local visible

	if v then
		visible = React.useMemo(function()
			return React.joinBindings({ menuPosX = menuPosX, scrimTransparency = v9 }):map(function(p): boolean
				return p.menuPosX > -current2 or p.scrimTransparency < 1
			end)
		end, { current2 })
	else
		visible = v9:map(function(p): boolean
			return p < 1
		end)
	end

	local v17 = {
		DrawerContent = React.createElement("ScrollingFrame", {
			ref = ref5,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Selectable = false,
			Size = UDim2.new(0, props.menuWidth, 1, -topOffset - bottomOffset),
			Position = UDim2.new(0, leftOffset, 0, topOffset),
			CanvasSize = UDim2.new(0, props.menuWidth, 0, 0),
			Active = v6,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			ClipsDescendants = true,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = v6,
			ZIndex = 2
		}, props.children),
		DeviceSafeInsetsBackground = 0,
		SinkInput = 0
	}
	local deviceSafeInsetsBackground

	if deviceSafeInsets then
		deviceSafeInsetsBackground = React.createElement(Foundation.View, {
			Position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
			Size = UDim2.new(1, deviceSafeInsets.left, 1, deviceSafeInsets.top + deviceSafeInsets.bottom),
			backgroundStyle = props.backgroundStyle,
			ZIndex = 0
		})
	end

	v17.DeviceSafeInsetsBackground = deviceSafeInsetsBackground

	local createElement = React.createElement
	local position

	if deviceSafeInsets then
		position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top)
	end

	local size

	if deviceSafeInsets then
		size = UDim2.new(1, deviceSafeInsets.left, 1, deviceSafeInsets.top + deviceSafeInsets.bottom)
	else
		size = UDim2.fromScale(1, 1)
	end

	v17.SinkInput = createElement("ImageButton", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = position,
		Size = size,
		Selectable = false,
		AutoButtonColor = false,
		ZIndex = zIndex
	})

	local customEventHandlers = React.useMemo(function()
		if not FFlagEnableDrawerFocusNav then
			return {}
		end

		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					if FFlagFixDrawerNavigateBackWhileClosing then
						if v4:getValue() ~= DrawerPanelStatus.Closing then
							v13("focus-navigation-back")
						end
					else
						v13("focus-navigation-back")
					end

					object:cancel()
				end)
			}
		}
	end, { v13 })

	local createElement2 = React.createElement
	local view = Foundation.View
	local v18 = {
		testId = v and "drawer-root" or nil,
		Size = 0,
		ClipsDescendants = 0,
		backgroundStyle = 0,
		Visible = 0
	}
	local size2

	if clipsDescendants then
		size2 = UDim2.new(0, current2, 1, 0)
	else
		size2 = UDim2.fromScale(1, 1)
	end

	v18.Size = size2
	v18.ClipsDescendants = clipsDescendants
	v18.backgroundStyle = { Transparency = 1 }

	v18.Visible = visible
	local scrim

	if not clipsDescendants then
		if deviceSafeInsets then
			scrim = React.createElement(Foundation.View, {
				Position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
				Size = UDim2.new(
					1,
					deviceSafeInsets.left + deviceSafeInsets.right,
					1,
					deviceSafeInsets.top + deviceSafeInsets.bottom
				),
				backgroundStyle = { Transparency = 1 },
				ZIndex = 1
			}, {
				Scrim = React.createElement(Scrim, {
					onActivated = onActivated,
					transparencyBinding = v9,
					zIndex = 1,
					isModal = props.scrimIsModal
				})
			})
		else
			scrim = React.createElement(Scrim, {
				onActivated = onActivated,
				transparencyBinding = v9,
				zIndex = 1,
				isModal = props.scrimIsModal
			})
		end
	end

	local drawerAnimatedFrame

	if FFlagEnableDrawerFocusNav then
		local createElement3 = React.createElement
		local v19 = {
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.Drawer,
			frameProps = 0,
			isIsolated = true,
			customEventHandlers = 0
		}
		local frameProps = {
			Position = menuPosX:map(function(p)
				return UDim2.fromOffset(p, 0)
			end),
			ZIndex = 2,
			Size = UDim2.new(0, current2, 1, 0),
			BorderSizePixel = 0,
			BackgroundColor3 = backgroundColor,
			BackgroundTransparency = backgroundTransparency,
			Selectable = false,
			SelectionBehaviorRight = 0
		}
		local selectionBehaviorRight

		if clipsDescendants then
			selectionBehaviorRight = Enum.SelectionBehavior.Escape
		end

		frameProps.SelectionBehaviorRight = selectionBehaviorRight
		v19.frameProps = frameProps

		v19.customEventHandlers = customEventHandlers
		drawerAnimatedFrame = createElement3(focusNavigableSurfaceWrapper, v19, v17)
	else
		drawerAnimatedFrame = React.createElement(Foundation.View, {
			Position = menuPosX:map(function(p)
				return UDim2.fromOffset(p, 0)
			end),
			ZIndex = 2,
			Size = UDim2.new(0, current2, 1, 0),
			BorderSizePixel = 0,
			backgroundStyle = props.backgroundStyle,
			Selectable = false
		}, v17)
	end

	return createElement2(view, v18, { Scrim = scrim, DrawerAnimatedFrame = drawerAnimatedFrame })
end

return React.memo(fn)
