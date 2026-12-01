local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagEnableMenuTrailingBadge = SharedFlags.FFlagEnableMenuTrailingBadge
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local defineFastFlag = game:DefineFastFlag("AvatarSwitcherHamburgerExposure", false)
local defineFastString = game:DefineFastString("AvatarSwitcherIXPLayer", "UIEcosystem.User.Migration")

local Flags = require(script.Parent.Parent.Parent.Flags)
local FFlagUnibarMenuOpenSubmenu = Flags.FFlagUnibarMenuOpenSubmenu

local Flags2 = require(ChromeShared.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags2.FFlagTokenizeUnibarConstantsWithStyleProvider

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local gamepadUtils

if FFlagEnableConsoleExpControls then
	local InputUi = require(CorePackages.Workspace.Packages.InputUi)
	gamepadUtils = InputUi.Gamepad.GamepadUtils
else
	gamepadUtils = nil
end

local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local ScrollBarType = UIBlox.App.Container.Enum.ScrollBarType
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local IxpServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper)
local IXPServiceWrapper = IxpServiceWrapper.IXPServiceWrapper

local Foundation = require(CorePackages.Packages.Foundation)
local useCursor = Foundation.Hooks.useCursor

local Service = require(ChromeShared.Service)
local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local Constants = require(ChromeShared.Unibar.Constants)
local MenuIconContext

if FFlagEnableConsoleExpControls then
	MenuIconContext = require(ChromeShared.Parent.Parent.TopBar.Components.MenuIconContext)
else
	MenuIconContext = nil
end

local SubMenuContext = require(ChromeShared.Unibar.SubMenuContext)
local MenuTrailingBadge

if FFlagEnableMenuTrailingBadge then
	MenuTrailingBadge = require(ChromeShared.Unibar.MenuTrailingBadge)
else
	MenuTrailingBadge = nil
end

local UnibarStyle = Chrome.UnibarStyle

local UserInputService = game:GetService("UserInputService")

local useChromeMenuItems = require(ChromeShared.Hooks.useChromeMenuItems)
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local useTopbarInsetHeight = require(ChromeShared.Hooks.useTopbarInsetHeight)
local useMappedObservableValue = require(ChromeShared.Hooks.useMappedObservableValue)

local defineFastFlag2 = game:DefineFastFlag("FixChromeIntegrationLayoutBug", false)

local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local isSpatial = AppCommonLib.isSpatial

local SharedExperimentDefinition = require(CorePackages.Workspace.Packages.SharedExperimentDefinition)
local isInExperienceUIVREnabled = SharedExperimentDefinition.isInExperienceUIVREnabled
local SharedExperimentDefinition2 = require(CorePackages.Workspace.Packages.SharedExperimentDefinition)
local InExperienceUIVRIXP = SharedExperimentDefinition2.InExperienceUIVRIXP
local uiManager

if isInExperienceUIVREnabled then
	local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
	uiManager = VrSpatialUi.UIManager
else
	uiManager = nil
end

local IconHost = require(ChromeShared.Unibar.ComponentHosts.IconHost)
local RoundedSlot = Foundation.Enums.CursorType.RoundedSlot

local vector2 = Vector2.new(0, 0)

local _ = { Closed = 0, Open = 1 }

local v = {}

local function isOverDisabledRow(vector2_2: Vector2): boolean
	for _, v2 in CoreGui:GetGuiObjectsAtPosition(vector2_2.X, vector2_2.Y) do
		for ancestor in v do
			if v2 == ancestor or v2:IsDescendantOf(ancestor) then
				return true
			end
		end
	end

	return false
end

local items = {}
local v2 = nil

function MenuRow(props)
	local theme = useStyle().Theme
	local v3 = { Color = Color3.new(0, 0, 0), Transparency = 1 }
	local ICON_SIZE, SUB_MENU_ROW_HEIGHT, SUBMENU_PADDING_LEFT, SUBMENU_PADDING_RIGHT, SUBMENU_ROW_LABEL_FONT, SUBMENU_ROW_PADDING, SUBMENU_ROW_CORNER_RADIUS

	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		local v4 = UnibarStyle.use()
		ICON_SIZE = v4.ICON_SIZE
		SUB_MENU_ROW_HEIGHT = v4.SUB_MENU_ROW_HEIGHT
		SUBMENU_PADDING_LEFT = v4.SUBMENU_PADDING_LEFT
		SUBMENU_PADDING_RIGHT = v4.SUBMENU_PADDING_RIGHT
		SUBMENU_ROW_LABEL_FONT = v4.SUBMENU_ROW_LABEL_FONT
		SUBMENU_ROW_PADDING = v4.SUBMENU_ROW_PADDING
		SUBMENU_ROW_CORNER_RADIUS = v4.SUBMENU_ROW_CORNER_RADIUS
	else
		ICON_SIZE = Constants.ICON_SIZE
		SUB_MENU_ROW_HEIGHT = Constants.SUB_MENU_ROW_HEIGHT
		SUBMENU_PADDING_LEFT = Constants.SUBMENU_PADDING_LEFT
		SUBMENU_PADDING_RIGHT = Constants.SUBMENU_PADDING_RIGHT
		SUBMENU_ROW_LABEL_FONT = Constants.SUBMENU_ROW_LABEL_FONT
		SUBMENU_ROW_PADDING = Constants.SUBMENU_ROW_PADDING
		SUBMENU_ROW_CORNER_RADIUS = Constants.SUBMENU_ROW_CORNER_RADIUS
	end

	local v4 = React.useContext(SubMenuContext)
	local v5

	if FFlagEnableConsoleExpControls then
		v5 = React.useContext(MenuIconContext)
	end

	local v6, v7 = React.useBinding(v3)

	local onStateChanged = React.useCallback(function(_, p)
		if p == ControlState.Pressed then
			v7(theme.BackgroundOnPress)
		elseif p == ControlState.Hover then
			v7(theme.BackgroundOnHover)
		else
			v7(v3)
		end
	end)
	local menuTrailingBadgeConfig

	if FFlagEnableMenuTrailingBadge then
		menuTrailingBadgeConfig = props.integration.menuTrailingBadgeConfig
	end

	local v8 = FFlagAllowGrayUnsupportedFeatures and props.integration.isDisabled == true
	local ref

	if FFlagAllowGrayUnsupportedFeatures then
		ref = React.useRef(nil)
	else
		ref = nil
	end

	if FFlagAllowGrayUnsupportedFeatures then
		React.useEffect(function()
			local current

			if ref then
				current = ref.current
			else
				current = nil
			end

			if v8 and current then
				v[current] = true
				return function()
					v[current] = nil
				end
			end

			return nil
		end, { v8 })
	end

	local v9

	if FFlagAllowGrayUnsupportedFeatures then
		v9 = { props.id, props.activated, props.integration, v8 }
	else
		v9 = { props.id }
	end

	local v10 = React.useCallback(function()
		if FFlagAllowGrayUnsupportedFeatures and v8 then
			if props.integration.disabledActivated then
				props.integration.disabledActivated(props.integration)
			end
		else
			if not FFlagEnableConsoleExpControls then
				props.activated()

				return
			end

			Service:disableFocusNav()
			GuiService.SelectedCoreObject = nil
			Service:setShortcutBar(nil)
			Service:selectedItem():set(nil)
			props.activated()
		end
	end, v9)

	local createElement = React.createElement
	local size

	if FFlagEnableMenuTrailingBadge then
		size = UDim2.fromScale(1, 1)
	else
		size = UDim2.new(1, -ICON_SIZE - SUBMENU_PADDING_LEFT - SUBMENU_PADDING_RIGHT, 1, 0)
	end

	local colorStyle

	if v4 then
		colorStyle = {
			Color = theme.TextEmphasis.Color,
			Transparency = v4:map(function(p: number)
				if FFlagAllowGrayUnsupportedFeatures and v8 then
					return 1 - p * 0.5
				end

				return 1 - p
			end)
		}
	elseif FFlagAllowGrayUnsupportedFeatures and v8 then
		colorStyle = {
			Color = theme.TextEmphasis.Color,
			Transparency = 1 - (1 - theme.TextEmphasis.Transparency) * 0.5
		}
	else
		colorStyle = theme.TextEmphasis
	end

	local v11 = createElement(StyledTextLabel, {
		size = size,
		lineHeight = 1,
		fontStyle = SUBMENU_ROW_LABEL_FONT,
		colorStyle = colorStyle,
		text = props.integration.label,
		textTruncate = Enum.TextTruncate.AtEnd,
		textXAlignment = Enum.TextXAlignment.Left,
		fluidSizing = true,
		richText = true
	})

	if FFlagEnableMenuTrailingBadge then
		v11 = React.createElement(
			"Frame",
			{ Size = UDim2.fromScale(0, 1), BackgroundTransparency = 1, BorderSizePixel = 0 },
			{
				UIFlexItem = React.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
				StyledTextLabel = v11
			}
		)
	end

	local createElement2 = React.createElement
	local fragment = React.Fragment
	local v12 = {
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, SUBMENU_PADDING_LEFT),
			PaddingRight = UDim.new(0, SUBMENU_PADDING_RIGHT)
		}),
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, SUBMENU_ROW_PADDING)
		}),
		IconHost = React.createElement(IconHost, {
			integration = props,
			disableButtonBehaviors = true
		}),
		Label = v11,
		TrailingBadge = 0
	}
	local trailingBadge

	if FFlagEnableMenuTrailingBadge and menuTrailingBadgeConfig then
		trailingBadge = React.createElement(MenuTrailingBadge, {
			integrationId = props.integration.id,
			config = menuTrailingBadgeConfig
		})
	end

	v12.TrailingBadge = trailingBadge
	local v13 = createElement2(fragment, nil, v12)

	local v14 = (not isInExperienceUIVREnabled or InExperienceUIVRIXP:isSpatialUIScalingFixEnabled()) and 1
		or uiManager.getInstance():getAdditionalCameraScaleIfNeeded()

	local createElement3 = React.createElement
	local v15 = {
		["Size"] = nil,
		["Size"] = nil,
		["Size"] = nil,
		Size = UDim2.new(1, 0, 0, SUB_MENU_ROW_HEIGHT * v14),
		BorderSizePixel = 0,
		BackgroundTransparency = v6:map(function(p)
			return p.Transparency
		end),
		BackgroundColor3 = v6:map(function(p)
			return p.Color
		end),
		SelectionImageObject = useCursor(RoundedSlot),
		[React.Event.Activated] = v10
	}
	local ref2

	if FFlagAllowGrayUnsupportedFeatures then
		ref2 = ref
	end

	v15.ref = ref2
	v15.LayoutOrder = props.order
	v15.onStateChanged = onStateChanged
	local nextSelectionLeft

	if FFlagEnableConsoleExpControls then
		nextSelectionLeft = v5.menuIconRef
	end

	v15.NextSelectionLeft = nextSelectionLeft
	local v16 = {
		UICorner = React.createElement("UICorner", {
			CornerRadius = UDim.new(0, SUBMENU_ROW_CORNER_RADIUS)
		}),
		RowLabel = 0
	}

	if defineFastFlag2 then
		v13 = React.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 1, 0),
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = props.order
			},
			{ RowContent = v13 }
		)
	end

	v16.RowLabel = v13
	return createElement3(Interactable, v15, v16)
end

function isLeft(p): boolean
	return p == Enum.HorizontalAlignment.Left
end

function SubMenu(props)
	local v3 = useStyle()

	local theme = v3.Theme
	local ref = React.useRef(nil)
	local v4 = useObservableValue(ViewportUtil.screenSize)
	local v5 = useTopbarInsetHeight()
	local UNIBAR_LEFT_MARGIN, ICON_CELL_WIDTH, UNIBAR_END_PADDING, SUB_MENU_ROW_HEIGHT, SUBMENU_CORNER_RADIUS, SUBMENU_BOTTOM_PADDING

	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		local v6 = UnibarStyle.use()
		UNIBAR_LEFT_MARGIN = v6.UNIBAR_LEFT_MARGIN
		ICON_CELL_WIDTH = v6.ICON_CELL_WIDTH
		UNIBAR_END_PADDING = v6.UNIBAR_END_PADDING
		SUB_MENU_ROW_HEIGHT = v6.SUB_MENU_ROW_HEIGHT
		SUBMENU_CORNER_RADIUS = v6.SUBMENU_CORNER_RADIUS
		SUBMENU_BOTTOM_PADDING = v6.SUBMENU_BOTTOM_PADDING
	else
		UNIBAR_LEFT_MARGIN = Constants.UNIBAR_LEFT_MARGIN
		ICON_CELL_WIDTH = Constants.ICON_CELL_WIDTH
		UNIBAR_END_PADDING = Constants.UNIBAR_END_PADDING
		SUB_MENU_ROW_HEIGHT = Constants.SUB_MENU_ROW_HEIGHT
		SUBMENU_CORNER_RADIUS = Constants.SUBMENU_CORNER_RADIUS
		SUBMENU_BOTTOM_PADDING = Constants.SUBMENU_BOTTOM_PADDING
	end

	local v6 = SUB_MENU_ROW_HEIGHT * 0.5
	React.useEffect(function()
		local function moveLeft() -- 2 equivalent calls inferred from this helper
			if ref.current and ref.current:IsAncestorOf(GuiService.SelectedCoreObject) then
				Service:setSelectedByOffset(-1)
			end
		end

		local function moveRight() -- 2 equivalent calls inferred from this helper
			if ref.current and ref.current:IsAncestorOf(GuiService.SelectedCoreObject) then
				Service:setSelectedByOffset(1)
			end
		end

		local inputChangedConnection

		if FFlagEnableConsoleExpControls then
			inputChangedConnection = UserInputService.InputChanged:Connect(function(_)
				local gamepadState = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)

				for _, v7 in gamepadState do
					if v7.KeyCode ~= Enum.KeyCode.Thumbstick1 then
						continue
					end

					local x = gamepadUtils.normalizeStickByDeadzone(Vector2.new(v7.Position.X, v7.Position.Y)).X

					if x < -0.5 then
						moveLeft() -- inferred equivalent call
					elseif x > 0.5 then
						moveRight() -- inferred equivalent call
					end
				end
			end)
		else
			inputChangedConnection = nil
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input)
			local keyCode = input.KeyCode

			if keyCode == Enum.KeyCode.Left or keyCode == Enum.KeyCode.DPadLeft then
				moveLeft() -- inferred equivalent call
			elseif keyCode == Enum.KeyCode.Right or keyCode == Enum.KeyCode.DPadRight then
				moveRight() -- inferred equivalent call
			end
		end)

		return function()
			if FFlagEnableConsoleExpControls then
				inputChangedConnection:Disconnect()
			end

			inputBeganConnection:Disconnect()
		end
	end, {})

	if defineFastFlag then
		React.useEffect(function()
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(defineFastString)
		end, {})
	end

	local v7 = v5 + ICON_CELL_WIDTH
	local v8 = not (props and props.items) and 0 or SUB_MENU_ROW_HEIGHT * #props.items
	local v9 = v8 * ((not isInExperienceUIVREnabled or InExperienceUIVRIXP:isSpatialUIScalingFixEnabled()) and 1 or uiManager.getInstance():getAdditionalCameraScaleIfNeeded())
	local v10 = if props.panelSize then props.panelSize.Y else v9
	local v11 = isInExperienceUIVREnabled and isSpatial()
	local v12

	if v11 then
		v12 = math.min(v9, v10)
	else
		v12 = math.min(v4.Y - v7, v8)
	end

	if not v11 and v4.Y - v7 < v8 then
		local v13 = math.floor((v4.Y - v7) / SUB_MENU_ROW_HEIGHT)

		if SUB_MENU_ROW_HEIGHT * v13 + v6 <= v4.Y - v7 then
			v12 = SUB_MENU_ROW_HEIGHT * v13 + v6
		else
			v12 = SUB_MENU_ROW_HEIGHT * v13 - v6
		end
	end

	local children = {
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		UISizeConstraint = 0,
		BottomPadding = 0
	}

	local createElement = React.createElement
	local minSize

	if UserGameSettings.ReducedMotion or not props.menuTransition then
		minSize = Vector2.new(0, v12)
	else
		minSize = props.menuTransition:map(function(p)
			return Vector2.new(0, v12 * p)
		end)
	end

	children.UISizeConstraint = createElement("UISizeConstraint", { MinSize = minSize })

	children.BottomPadding = React.createElement("Frame", {
		Size = UDim2.new(0, 0, 0, SUBMENU_BOTTOM_PADDING),
		BackgroundTransparency = 1,
		LayoutOrder = 10000
	})

	for _, item in props.items do
		children[item.id] = React.createElement(MenuRow, item)
	end

	local v13 = useMappedObservableValue(Service:orderAlignment(), isLeft)

	local v14 = v3.Theme.BackgroundUIContrast.Transparency * v3.Settings.PreferredTransparency
	local anchorPoint

	if v11 then
		anchorPoint = Vector2.new(0, 1)
	elseif v13 then
		anchorPoint = Vector2.zero
	else
		anchorPoint = Vector2.new(1, 0)
	end

	local createElement2 = React.createElement
	local udim

	if v11 then
		local v15

		if v11 then
			v15 = math.min(v9, v10)
		else
			v15 = v9
		end

		udim = UDim2.new(1, 0, 0, v15)
	else
		udim = UDim2.new(0, ICON_CELL_WIDTH * 4 + UNIBAR_LEFT_MARGIN + UNIBAR_END_PADDING * 2, 0, 0)
	end

	local position

	if v11 then
		position = UDim2.new(0, 0, 1, 0)
	else
		position = UDim2.new(0, -v5 - 2 + UNIBAR_LEFT_MARGIN, 0, 0)
	end

	local v15 = {
		Size = udim,
		AnchorPoint = anchorPoint,
		Position = position,
		BackgroundColor3 = theme.BackgroundUIContrast.Color,
		BackgroundTransparency = 0,
		AutomaticSize = 0,
		ref = 0,
		SelectionGroup = 0,
		SelectionBehaviorDown = 0
	}
	local backgroundTransparency

	if props.menuTransition then
		backgroundTransparency = props.menuTransition:map(function(p)
			return v14 + (1 - v14) * (1 - p)
		end)
	else
		backgroundTransparency = v14
	end

	v15.BackgroundTransparency = backgroundTransparency
	local automaticSize

	if not v11 then
		automaticSize = Enum.AutomaticSize.Y
	end

	v15.AutomaticSize = automaticSize
	v15.ref = ref
	v15.SelectionGroup = FFlagEnableConsoleExpControls and true or nil
	local selectionBehaviorDown

	if FFlagEnableConsoleExpControls then
		selectionBehaviorDown = Enum.SelectionBehavior.Stop
	end

	v15.SelectionBehaviorDown = selectionBehaviorDown
	local v16 = {
		UICorner = React.createElement("UICorner", {
			CornerRadius = UDim.new(0, SUBMENU_CORNER_RADIUS)
		}),
		ScrollingFrame = 0
	}

	local createElement3 = React.createElement
	local v17 = {
		size = UDim2.new(1, 0, 1, 0),
		canvasSizeY = 0,
		selectable = false,
		scrollBarType = 0
	}

	if v11 then
		v8 = v9
	end

	v17.canvasSizeY = UDim.new(0, v8)

	v17.scrollBarType = ScrollBarType.Compact
	v16.ScrollingFrame = createElement3(VerticalScrollView, v17, children)
	return createElement2("Frame", v15, v16)
end

return function(p)
	local children = {}

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local v3 = useObservableValue(Service:currentSubMenu())

	local _, setState = React.useState(0)

	local v4 = useChromeMenuItems()
	local items2 = {}

	local menuTransition, v5 = ReactOtter.useAnimatedBinding(0, function(p2)
		setState(p2)
	end)

	React.useEffect(function()
		items = items2
		v2 = v3

		if v3 then
			setState(0)
			v5(ReactOtter.spring(1, Constants.MENU_ANIMATION_SPRING))

			ref3.current = UserInputService.TouchStarted:Connect(function(p2)
				vector2 = Vector2.new(p2.Position.X, p2.Position.Y)
			end)

			ref2.current = UserInputService.TouchTap:Connect(function(list)
				if
					list[1] - vector2 ~= Vector2.zero
					or FFlagAllowGrayUnsupportedFeatures and isOverDisabledRow(list[1])
				then
					return
				end

				local v6 = Service:currentSubMenu():get()

				if v6 then
					Service:toggleSubMenu(v6)
				end
			end)

			ref.current = UserInputService.InputEnded:Connect(function(input, _)
				if isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter() then
					return
				end

				local v6 = input.UserInputType == Enum.UserInputType.MouseButton1

				if
					FFlagAllowGrayUnsupportedFeatures
					and v6
					and isOverDisabledRow(Vector2.new(input.Position.X, input.Position.Y))
				then
					return
				end

				local v7 = Service:currentSubMenu():get()

				if v7 and v6 then
					Service:toggleSubMenu(v7)
				end
			end)
		else
			setState(1)
			v5(ReactOtter.spring(0, Constants.MENU_ANIMATION_SPRING))
		end

		return function()
			if ref.current then
				ref.current:Disconnect()
				ref.current = nil
			end

			if ref2.current then
				ref2.current:Disconnect()
				ref2.current = nil
			end

			if ref3.current then
				ref3.current:Disconnect()
				ref3.current = nil
			end
		end
	end, { v3 })

	if v3 and v4 then
		for _, v6 in v4 do
			if v3 == v6.id then
				items2 = v6.children
				break
			end
		end
	end

	if #items2 > 0 then
		children[v3] = React.createElement(SubMenu, {
			items = items2,
			menuTransition = menuTransition,
			panelSize = p.panelSize
		})
	elseif #items > 0 then
		children[v2] = React.createElement(SubMenu, {
			items = items,
			menuTransition = menuTransition,
			panelSize = p.panelSize
		})
	end

	local createElement = React.createElement
	local size

	if isInExperienceUIVREnabled and isSpatial() then
		size = UDim2.new(1, 0, 1, 0)
	else
		size = UDim2.new(0, 0, 1, 0)
	end

	local ref4

	if FFlagUnibarMenuOpenSubmenu then
		ref4 = p.subMenuHostRef
	end

	return createElement("Frame", {
		Name = "SubMenuHost",
		Size = size,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		ref = ref4
	}, React.createElement(SubMenuContext.Provider, { value = menuTransition }, children))
end
