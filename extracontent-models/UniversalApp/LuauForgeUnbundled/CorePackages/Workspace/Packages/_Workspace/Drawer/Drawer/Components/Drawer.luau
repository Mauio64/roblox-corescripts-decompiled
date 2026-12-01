local UserInputService = game:GetService("UserInputService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/React")
local ReactIs = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/ReactIs")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Foundation")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/ReactOtter")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Signals")
local GetDrawerVisibleStore = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Stores/GetDrawerVisibleStore")
local useSetDrawerVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Hooks/useSetDrawerVisible")
local useSetDrawerShouldMount = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Hooks/useSetDrawerShouldMount")
local useSetDrawerAnimating = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Hooks/useSetDrawerAnimating")
local module10 = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Components/Scrim")
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Constants")
require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Types")
local drawerPanelStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Enum").DrawerPanelStatus

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/SharedFlags")
local fFlagEnableDrawerFocusNav = SharedFlags.FFlagEnableDrawerFocusNav
local fFlagEnableDrawerAnimatingHook = SharedFlags.FFlagEnableDrawerAnimatingHook
local fFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local fFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local v5 = fFlagSideSheetOpenPeoplePage or fFlagKeepSideSheetOpenBesideMenu
local fFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets
local fFlagFixDrawerNavigateBackWhileClosing = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/Drawer/Flags").FFlagFixDrawerNavigateBackWhileClosing
local focusNavigableSurfaceWrapper, focusNavigableSurfaceIdentifierEnum, focusNavigationEventNameEnum, v6

if fFlagEnableDrawerFocusNav then
	local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/FocusNavigationUtils")
	focusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
	focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
	focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
	v6 = require("@game/CorePackages/Workspace/Packages/_Workspace/Drawer/InputHandlers")
else
	focusNavigationEventNameEnum = nil
	v6 = nil
	focusNavigableSurfaceWrapper = nil
	focusNavigableSurfaceIdentifierEnum = nil
end

local function fn(props)
	local v7 = useSetDrawerVisible()
	local v8 = useSetDrawerShouldMount()

	local fn2 = not fFlagEnableDrawerAnimatingHook and function(p2) end or useSetDrawerAnimating()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local v9, v10 = React.useBinding(drawerPanelStatus.Scrollable)
	local v11 = React.useMemo(function()
		return v9:map(function(p2): boolean
			return p2 == drawerPanelStatus.Scrollable
		end)
	end, {})

	local v12 = React.useMemo(function()
		return v9:map(function(p2): number
			if p2 == drawerPanelStatus.Movable then
				return 3
			end

			return 1
		end)
	end, {})
	local v13

	if fFlagEnableDrawerFocusNav then
		v13 = React.useMemo(function()
			local backgroundStyle = props.backgroundStyle

			if backgroundStyle == nil then
				return nil
			end

			if ReactIs.isBinding(backgroundStyle) then
				return backgroundStyle:map(function(p2)
					return p2.Color3
				end)
			end

			return backgroundStyle.Color3
		end, { props.backgroundStyle })
	end

	local v14

	if fFlagEnableDrawerFocusNav then
		v14 = React.useMemo(function()
			local backgroundStyle = props.backgroundStyle

			if backgroundStyle == nil then
				return nil
			end

			if ReactIs.isBinding(backgroundStyle) then
				return backgroundStyle:map(function(p2)
					return p2.Transparency
				end)
			end

			return backgroundStyle.Transparency
		end, { props.backgroundStyle })
	end

	local topOffset = props.topOffset or 0
	local bottomOffset = props.bottomOffset or 0
	local leftOffset = props.leftOffset or 0
	local deviceSafeInsets = if fFlagFixOverlayTopInsetForDeviceSafeInsets then props.deviceSafeInsets else nil
	local v15 = v5 and props.allowOutsideInteraction == true
	local v16 = props.menuWidth + leftOffset
	local ref3 = React.useRef(false)

	local v17 = React.useCallback(function(p2)
		if fFlagEnableDrawerAnimatingHook then
			fn2(false)
		end

		if v9:getValue() == drawerPanelStatus.Closing then
			v10(drawerPanelStatus.Scrollable)
		end

		if p2 == -v16 then
			v8(false)
		end
	end, (v5 or fFlagEnableDrawerAnimatingHook) and { v16, fn2, v8 } or {})

	local v18, v19 = ReactOtter.useAnimatedBinding(-v16, v17)

	local ref4 = React.useRef(v16)
	ref4.current = v16

	local ref5 = React.useRef(nil)
	local v20, v21 = ReactOtter.useAnimatedBinding(1)
	local v22

	if v5 then
		v22 = React.useCallback(function(p2): boolean
			local current = ref5.current

			if current == nil then
				return false
			end

			local position = p2.Position
			local absolutePosition = current.AbsolutePosition
			local absoluteSize = current.AbsoluteSize
			return position.X >= absolutePosition.X
				and position.X <= absolutePosition.X + absoluteSize.X
				and position.Y >= absolutePosition.Y
				and position.Y <= absolutePosition.Y + absoluteSize.Y
		end, {})
	else
		v22 = nil
	end

	local useCallback = React.useCallback
	local function fn3(p2)
		v7(false)
		v10(drawerPanelStatus.Closing)

		if props.onDrawerClosedAnalytics then
			props.onDrawerClosedAnalytics({ source = p2 })
		end
	end

	local v23

	if v5 then
		v23 = { props.onDrawerClosedAnalytics, v7 }
	else
		v23 = { props.onDrawerClosedAnalytics }
	end

	local v24 = useCallback(fn3, v23)

	local v25 = React.useCallback(function(p2)
		if not ref3.current or v9:getValue() == drawerPanelStatus.Closing or v15 and not v22(p2) then
			return
		end

		ref.current = p2.Position
		ref2.current = DateTime.now().UnixTimestampMillis
		v10(drawerPanelStatus.Static)
	end, v5 and { v15, v22 } or {})

	local v26 = React.useCallback(function(p2)
		if
			ref3.current
			and ref.current ~= nil
			and ref2.current ~= nil
			and v9:getValue() == drawerPanelStatus.Movable
		then
			local v27 = ref.current.X - p2.Position.X

			if ref4.current * Constants.DRAWER_SWIPE_THRESHOLD_PERCENT <= v27 then
				v24("swipe")
			elseif v27 > 0 then
				local v28 = (DateTime.now().UnixTimestampMillis - ref2.current) / 1000

				if v28 > 0.01 and v27 / v28 >= Constants.DRAWER_VELOCITY_THRESHOLD then
					v24("swipe")
				end
			end

			if v9:getValue() ~= drawerPanelStatus.Closing then
				if fFlagEnableDrawerAnimatingHook then
					fn2(true)
				end

				v19(ReactOtter.ease(0, Constants.DRAWER_ANIM_SETTINGS))
				v10(drawerPanelStatus.Scrollable)
			end

			ref.current = nil
			ref2.current = nil
			return
		end

		ref.current = nil
		ref2.current = nil
	end, fFlagEnableDrawerAnimatingHook and { v24, fn2 } or {})

	local v27 = React.useCallback(function(p2)
		if not ref3.current or (ref.current == nil or v9:getValue() == drawerPanelStatus.Closing) then
			return
		end

		local v28 = p2.Position.X - ref.current.X

		if v9:getValue() == drawerPanelStatus.Static then
			local v29 = p2.Position.Y - ref.current.Y

			if math.abs(v28) > math.abs(v29) then
				v10(drawerPanelStatus.Movable)
			else
				v10(drawerPanelStatus.Scrollable)
			end
		end

		if v9:getValue() == drawerPanelStatus.Movable and v28 < 0 then
			v19(ReactOtter.instant(v28))
		end

		if p2.Position.X > ref.current.X then
			ref.current = p2.Position
		end
	end, {})

	React.useEffect(function()
		local getDrawerVisible = GetDrawerVisibleStore(false).getDrawerVisible
		return Signals.createEffect(function(p2)
			local drawerVisible = getDrawerVisible(p2)
			ref3.current = drawerVisible

			local v28 = drawerVisible and 0 or -ref4.current

			if fFlagEnableDrawerAnimatingHook then
				fn2(true)
			end

			v19(ReactOtter.ease(v28, Constants.DRAWER_ANIM_SETTINGS))

			if not v5 then
				local v29 = not drawerVisible and 1 or Constants.SCRIM_TRANSPARENCY
				v21(ReactOtter.ease(v29, Constants.DRAWER_ANIM_SETTINGS))
			end
		end)
	end, fFlagEnableDrawerAnimatingHook and { fn2 } or {})

	if v5 then
		React.useEffect(function()
			local getDrawerVisible = GetDrawerVisibleStore(false).getDrawerVisible
			return Signals.createEffect(function(p2)
				local v28 = (not getDrawerVisible(p2) or v15) and 1 or Constants.SCRIM_TRANSPARENCY

				v21(ReactOtter.ease(v28, Constants.DRAWER_ANIM_SETTINGS))
			end)
		end, { v15 })
	end

	React.useEffect(function()
		if v5 and not ref3.current and v18:getValue() ~= -v16 then
			v19(ReactOtter.instant(-v16))
		end
	end, { v16 })

	React.useEffect(function()
		local touchStartedConnection = UserInputService.TouchStarted:Connect(v25)
		local touchEndedConnection = UserInputService.TouchEnded:Connect(v26)
		local touchMovedConnection = UserInputService.TouchMoved:Connect(v27)
		return function()
			touchStartedConnection:Disconnect()
			touchEndedConnection:Disconnect()
			touchMovedConnection:Disconnect()
		end
	end, v5 and { v26, v27, v25 } or {})

	local v28 = React.useCallback(function()
		if v9:getValue() == drawerPanelStatus.Closing then
			return
		end

		if v9:getValue() ~= drawerPanelStatus.Movable then
			v24("shield")
		end
	end, { v9, v24 })
	local v29

	if v5 then
		v29 = React.useMemo(function()
			return React.joinBindings({ menuPosX = v18, scrimTransparency = v20 }):map(function(p2): boolean
				return p2.menuPosX > -v16 or p2.scrimTransparency < 1
			end)
		end, { v16 })
	else
		v29 = v20:map(function(p2): boolean
			return p2 < 1
		end)
	end

	local v30 = {
		DrawerContent = React.createElement("ScrollingFrame", {
			ref = ref5,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Selectable = false,
			Size = UDim2.new(0, props.menuWidth, 1, -topOffset - bottomOffset),
			Position = UDim2.new(0, leftOffset, 0, topOffset),
			CanvasSize = UDim2.new(0, props.menuWidth, 0, 0),
			Active = v11,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			ClipsDescendants = true,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = v11,
			ZIndex = 2
		}, props.children),
		DeviceSafeInsetsBackground = 0,
		SinkInput = 0
	}

	local v31 = if deviceSafeInsets then React.createElement(Foundation.View, {
		Position = UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top),
		Size = UDim2.new(1, deviceSafeInsets.left, 1, deviceSafeInsets.top + deviceSafeInsets.bottom),
		backgroundStyle = props.backgroundStyle,
		ZIndex = 0
	}) else nil
	v30.DeviceSafeInsetsBackground = v31

	local createElement = React.createElement

	local v34 = if deviceSafeInsets then UDim2.fromOffset(-deviceSafeInsets.left, -deviceSafeInsets.top) else nil

	local v35 = if deviceSafeInsets then UDim2.new(
		1,
		deviceSafeInsets.left,
		1,
		deviceSafeInsets.top + deviceSafeInsets.bottom
	) else UDim2.fromScale(1, 1)
	v30.SinkInput = createElement("ImageButton", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = v34,
		Size = v35,
		Selectable = false,
		AutoButtonColor = false,
		ZIndex = v12
	})

	local v36 = React.useMemo(function()
		if not fFlagEnableDrawerFocusNav then
			return {}
		end

		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = v6.onRelease(function(object)
					if fFlagFixDrawerNavigateBackWhileClosing then
						if v9:getValue() ~= drawerPanelStatus.Closing then
							v24("focus-navigation-back")
						end
					else
						v24("focus-navigation-back")
					end

					object:cancel()
				end)
			}
		}
	end, { v24 })

	local createElement2 = React.createElement
	local view = Foundation.View
	local v37 = {
		testId = v5 and "drawer-root" or nil,
		Size = 0,
		ClipsDescendants = 0,
		backgroundStyle = 0,
		Visible = 0
	}

	local v38 = if v15 then UDim2.new(0, v16, 1, 0) else UDim2.fromScale(1, 1)
	v37.Size = v38
	v37.ClipsDescendants = v15
	v37.backgroundStyle = { Transparency = 1 }

	v37.Visible = v29
	local v40

	if not v15 then
		if deviceSafeInsets then
			v40 = React.createElement(Foundation.View, {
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
				Scrim = React.createElement(module10, {
					onActivated = v28,
					transparencyBinding = v20,
					zIndex = 1,
					isModal = props.scrimIsModal
				})
			})
		else
			v40 = React.createElement(module10, {
				onActivated = v28,
				transparencyBinding = v20,
				zIndex = 1,
				isModal = props.scrimIsModal
			})
		end
	end

	local v41

	if fFlagEnableDrawerFocusNav then
		local createElement3 = React.createElement
		local v43 = {
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.Drawer,
			frameProps = 0,
			isIsolated = true,
			customEventHandlers = 0
		}
		local v44 = {
			Position = v18:map(function(p2)
				return UDim2.fromOffset(p2, 0)
			end),
			ZIndex = 2,
			Size = UDim2.new(0, v16, 1, 0),
			BorderSizePixel = 0,
			BackgroundColor3 = v13,
			BackgroundTransparency = v14,
			Selectable = false,
			SelectionBehaviorRight = 0
		}

		local v45 = if v15 then Enum.SelectionBehavior.Escape else nil
		v44.SelectionBehaviorRight = v45
		v43.frameProps = v44

		v43.customEventHandlers = v36
		v41 = createElement3(focusNavigableSurfaceWrapper, v43, v30)
	else
		v41 = React.createElement(Foundation.View, {
			Position = v18:map(function(p2)
				return UDim2.fromOffset(p2, 0)
			end),
			ZIndex = 2,
			Size = UDim2.new(0, v16, 1, 0),
			BorderSizePixel = 0,
			backgroundStyle = props.backgroundStyle,
			Selectable = false
		}, v30)
	end

	return createElement2(view, v37, { Scrim = v40, DrawerAnimatedFrame = v41 })
end

return React.memo(fn)
