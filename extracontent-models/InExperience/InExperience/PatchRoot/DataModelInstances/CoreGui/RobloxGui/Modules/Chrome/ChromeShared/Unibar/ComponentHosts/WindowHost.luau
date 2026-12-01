local ChromeShared = script:FindFirstAncestor("ChromeShared")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VRService = game:GetService("VRService")

local ReactOtter = require(CorePackages.Packages.ReactOtter)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local getUIScale = Display.GetDisplayStore(false).getUIScale

local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Interactable = UIBlox.Core.Control.Interactable
local useStyleSheet = Foundation.Hooks.useStyleSheet

local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local MouseIconOverrideService = CoreScriptsCommon.MouseIconOverrideService
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local named = AppCommonLib.Symbol.named("SelfieViewCursorOverride")

local debounce = require(ChromeShared.Utility.debounce)
local Service = require(ChromeShared.Service)
local Constants = require(ChromeShared.Unibar.Constants)
require(CorePackages.Workspace.Packages.Chrome)
local ChromeAnalytics = require(ChromeShared.Analytics.ChromeAnalytics)
local shouldRejectMultiTouch = require(ChromeShared.Utility.shouldRejectMultiTouch)

local CoreScriptsCommon2 = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local SettingsShowSignal = CoreScriptsCommon2.SettingsShowSignal
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen

local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local defineFastInt = game:DefineFastInt("ChromeWindowLayoutOrder", 2)

local defineFastFlag = game:DefineFastFlag("FixWindowDragError", false)
local defineFastFlag2 = game:DefineFastFlag("FixWindowDragStaleConnection", false)

local Flags = require(ChromeShared.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags.FFlagTokenizeUnibarConstantsWithStyleProvider

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

local useWindowSize = require(ChromeShared.Hooks.useWindowSize)

local v = { dampingRatio = 1, frequency = 3 }

local _ = { INTEGRATION = 1, CLOSE_BUTTON = 2, INPUT_SHIELD = 3, INPUT_WRAPPER = 4 }

local flag = false

return function(p)
	local v2 = useWindowSize(p.integration.integration)
	local ref = React.useRef(nil)
	local v3 = React.useRef(nil)
	local ref2

	if FFlagKeepSideSheetOpenBesideMenu then
		ref2 = React.useRef(nil)
	else
		ref2 = nil
	end

	local visible, v4 = React.useBinding(false)
	local v5 = 0
	local v6 = React.useMemo(function(): nil
		return nil
	end, {})

	local v7, v8 = React.useBinding(false)
	local v9, v10 = React.useBinding(false)
	local v11

	if FFlagTopBarSignalizeMenuOpen then
		v11 = React.joinBindings({ v7, v9 }):map(function(list)
			return list[1] or list[2]
		end)
	end

	local v12

	if not FFlagTopBarSignalizeMenuOpen then
		v12 = useSelector(function(p2)
			return p2.displayOptions.menuOpen or p2.displayOptions.inspectMenuOpen
		end)
	end

	local v13, v14

	if FFlagKeepSideSheetOpenBesideMenu then
		local state, setState = React.useState(function()
			return InExperienceSideSheet.isWindowBesideSideSheet(p.integration.integration.sideSheetOpenBehavior)
				and InExperienceSideSheet.getSideSheetVisibility(false)
				and InExperienceSideSheet.getHasRoomForPeoplePage()
		end)
		v13 = state

		local state2, setState2 = React.useState(function()
			return InExperienceSideSheet.getSideSheetVisibility(false)
		end)

		React.useEffect(function()
			return Signals.createEffect(function(p2)
				setState2(InExperienceSideSheet.getSideSheetVisibility(p2))

				if not InExperienceSideSheet.getHasRoomForPeoplePage(p2) then
					setState(false)
				end
			end)
		end, {})
		v14 = state2 and not v13
		React.useEffect(function()
			if not v13 then
				return nil
			end

			local id = p.integration.id

			if InExperienceSideSheet.getWindowShownBesideSideSheet(false) ~= id then
				InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
				InExperienceSideSheet.setWindowShownBesideSideSheet(id)
				InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
			end

			return function()
				if
					(not InExperienceSideSheet.getSideSheetVisibility(false) or InExperienceSideSheet.getHasRoomForPeoplePage(false))
					and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == id
				then
					InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
				end
			end
		end, { v13, p.integration.id })
	else
		v13 = false
		v14 = false
	end

	local v15, v16 = React.useBinding(false)

	local v17, v18 = ReactOtter.useAnimatedBinding(v2.X.Offset)
	local v19, v20 = ReactOtter.useAnimatedBinding(v2.Y.Offset)

	local v21 = React.useCallback(function()
		return Vector2.new(v17:getValue(), v19:getValue()) * (p.integration.integration.windowAnchorPoint or Vector2.zero)
	end, { v17, v19, p.integration })
	local v22

	if FFlagKeepSideSheetOpenBesideMenu then
		v22 = { v13, v2.X.Offset }
	else
		v22 = { v2.X.Offset }
	end

	local v23

	if FFlagKeepSideSheetOpenBesideMenu then
		v23 = { v13, v2.Y.Offset }
	else
		v23 = { v2.Y.Offset }
	end

	React.useEffect(function()
		if FFlagKeepSideSheetOpenBesideMenu and v13 or v17:getValue() == 0 then
			v18((ReactOtter.instant(v2.X.Offset)))
		else
			v18(ReactOtter.spring(v2.X.Offset, v))
		end
	end, v22)

	React.useEffect(function()
		if FFlagKeepSideSheetOpenBesideMenu and v13 or v19:getValue() == 0 then
			v20((ReactOtter.instant(v2.Y.Offset)))
		else
			v20(ReactOtter.spring(v2.Y.Offset, v))
		end
	end, v23)

	if FFlagTopBarSignalizeMenuOpen then
		React.useEffect(function()
			local effect = Signals.createEffect(function(p2)
				v10((CoreGuiCommon.Stores.GetInspectAndBuyStore(p2).getInspectAndBuyOpen(p2)))
			end)

			SettingsShowSignal:connect(function(p2)
				v8(p2)
			end)

			return function()
				effect()
			end
		end, {})
	end

	React.useEffect(function()
		local dragConnection = Service:dragConnection(p.integration.id)
		local connection, inputObject

		if dragConnection then
			connection = dragConnection.connection
			inputObject = dragConnection.inputObject
		else
			inputObject = nil
		end

		assert(ref.current ~= nil)
		assert(ref.current.Parent ~= nil)

		local current = ref.current
		local absoluteSize = ref.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize

		if connection == nil or FFlagKeepSideSheetOpenBesideMenu and v13 then
			if FFlagKeepSideSheetOpenBesideMenu and connection ~= nil then
				if connection.current then
					connection.current:Disconnect()
					connection.current = nil
				end

				Service:gesture(p.integration.id, nil)
			end

			local v24

			if FFlagTokenizeUnibarConstantsWithStyleProvider and p.position then
				local uiScale = getUIScale(false)
				local v25 = uiScale * p.position.X.Offset
				local v26 = uiScale * p.position.Y.Offset

				v24 = UDim2.new(p.position.X.Scale, v25, p.position.Y.Scale, v26)
			else
				v24 = p.position or UDim2.new()
			end

			if p.integration.integration.cachePosition then
				local v25 = Service:windowPosition(p.integration.id) or UDim2.new()
				local v26 = v25.X.Scale ~= 1 and 0 or absoluteSize.X
				current.Position = UDim2.new(0, v26 + v25.X.Offset, 0, v25.Y.Offset)
			else
				local v25 = v24.X.Scale ~= 1 and 0 or absoluteSize.X
				current.Position = UDim2.new(0, v25 + v24.X.Offset, 0, v24.Y.Offset)
			end

			local v25 = FFlagKeepSideSheetOpenBesideMenu
				and v13
				and InExperienceSideSheet.getBesideSideSheetWindowArea()

			if v25 then
				current.Position = UDim2.fromOffset(v25.position.X, v25.position.Y)
			end
		else
			v3 = connection

			if FFlagKeepSideSheetOpenBesideMenu and ref2 then
				ref2.current = connection
			end

			v4(true)

			if v3 then
				v18((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))
				v20((ReactOtter.instant(Constants.WINDOW_ICON_SIZE)))

				task.defer(v18, ReactOtter.spring(v2.X.Offset, v))
				task.defer(v20, ReactOtter.spring(v2.Y.Offset, v))

				local vector3 = Vector3.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y, 0)

				ChromeAnalytics.default:setWindowDefaultPosition(p.integration.id, Vector2.new(vector3.X, vector3.Y))

				v3.current = UserInputService.InputChanged:Connect(function(input, _)
					local position = input.Position

					if shouldRejectMultiTouch(inputObject, input) then
						return
					end

					local v24 = position - vector3
					local v25 = {
						X = math.clamp((v24 + vector3).X, 0, absoluteSize.X),
						Y = math.clamp((v24 + vector3).Y, 0, absoluteSize.Y)
					}

					current.Position = UDim2.fromOffset(v25.X, v25.Y)
				end)
			end
		end
	end, {})

	if FFlagKeepSideSheetOpenBesideMenu then
		React.useEffect(function()
			if v13 then
				return Signals.createEffect(function(p2)
					local besideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea(p2)

					if besideSideSheetWindowArea and ref.current then
						ref.current.Position = UDim2.fromOffset(
							besideSideSheetWindowArea.position.X,
							besideSideSheetWindowArea.position.Y
						)
					end
				end)
			end

			return nil
		end, { v13 })
	end

	local v24 = React.useCallback(function(udim: UDim2)
		if p.integration.integration.cachePosition then
			Service:updateWindowPosition(p.integration.id, udim)
		end
	end, { p.integration })

	local v25 = React.useCallback(function()
		if not VRService.VREnabled then
			flag = true
			MouseIconOverrideService.push(named, Enum.OverrideMouseIconBehavior.ForceShow)
		end
	end)

	local v26 = React.useCallback(function()
		if flag then
			flag = false
			MouseIconOverrideService.pop(named)
		end
	end)

	local v27 = FFlagKeepSideSheetOpenBesideMenu and { v21, v13 } or { v21 }
	local v28 = React.useCallback(function(_, p2)
		if FFlagKeepSideSheetOpenBesideMenu and v13 then
			return
		end

		assert(ref.current ~= nil)
		assert(ref.current.Parent ~= nil)

		local current = ref.current
		local absoluteSize = ref.current:FindFirstAncestorWhichIsA("ScreenGui").AbsoluteSize

		local v28 = v21()

		local position = p2.Position
		local vector3 = Vector3.new(ref.current.AbsolutePosition.X + v28.X, ref.current.AbsolutePosition.Y + v28.Y, 0)

		if p2.UserInputType == Enum.UserInputType.MouseButton1 or p2.UserInputType == Enum.UserInputType.Touch then
			ChromeAnalytics.default:onWindowTouchBegan(
				p.integration.id,
				Vector2.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y)
			)

			if defineFastFlag2 and v3.current then
				v3.current:Disconnect()
				v3.current = nil
				v4(false)
			end

			if (defineFastFlag2 or not v3.current) and not v15:getValue() then
				local x = vector3.X
				local v29

				if defineFastFlag then
					v29 = math.max(0, absoluteSize.X - (v17:getValue() - v28.X))
				else
					v29 = absoluteSize.X - (v17:getValue() - v28.X)
				end

				local v30 = { X = math.clamp(x, 0, v29), Y = 0 }

				local y = vector3.Y
				local v31

				if defineFastFlag then
					v31 = math.max(0, absoluteSize.Y - (v19:getValue() - v28.Y))
				else
					v31 = absoluteSize.Y - (v19:getValue() - v28.Y)
				end

				v30.Y = math.clamp(y, 0, v31)

				current.Position = UDim2.fromOffset(v30.X, v30.Y)
				v3.current = UserInputService.InputChanged:Connect(function(input, _)
					if shouldRejectMultiTouch(p2, input) then
						return
					end

					local position2 = input.Position
					local v32 = position2 - position
					local v37

					if defineFastFlag2 then
						v37 = v32.Magnitude
					else
						v37 = v5 + v32.Magnitude
					end

					v5 = v37

					if v5 > Constants.WINDOW_MIN_DRAG_DISTANCE then
						v4(true)

						local x2 = (v32 + vector3).X
						local x3 = v28.X
						local v39

						if defineFastFlag then
							v39 = math.max(v28.X, absoluteSize.X - (v17:getValue() - v28.X))
						else
							v39 = absoluteSize.X - (v17:getValue() - v28.X)
						end

						local v38 = { X = math.clamp(x2, x3, v39), Y = 0 }

						local y2 = (v32 + vector3).Y
						local y3 = v28.Y
						local v40

						if defineFastFlag then
							v40 = math.max(v28.Y, absoluteSize.Y - (v19:getValue() - v28.Y))
						else
							v40 = absoluteSize.Y - (v19:getValue() - v28.Y)
						end

						v38.Y = math.clamp(y2, y3, v40)

						current.Position = UDim2.fromOffset(v38.X, v38.Y)
						ChromeAnalytics.default:onWindowDrag(p.integration.id, position2)
					end
				end)
			end
		end
	end, v27)

	local function fn(current): boolean
		local parent = current.Parent

		local offset = current.Position.X.Offset
		local offset2 = current.Position.Y.Offset

		local v29 = v21()

		local absoluteSize = parent.AbsoluteSize

		return offset < v29.X
			or absoluteSize.X - (v17:getValue() - v29.X) < offset
			or offset2 < v29.Y
			or absoluteSize.Y - (v19:getValue() - v29.Y) < offset2
	end

	local v29 = FFlagKeepSideSheetOpenBesideMenu and { v21, v13, p.integration, v2 } or { v21 }
	local v30 = React.useCallback(function(flag2: boolean?)
		if ref == nil or ref.current == nil then
			return
		end

		assert(ref.current ~= nil)
		assert(ref.current.Parent ~= nil)

		local current = ref.current

		if FFlagKeepSideSheetOpenBesideMenu and v13 then
			local besideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea()

			if besideSideSheetWindowArea then
				current.Position = UDim2.fromOffset(
					besideSideSheetWindowArea.position.X,
					besideSideSheetWindowArea.position.Y
				)
			end
		else
			local offset = current.Position.X.Offset
			local offset2 = current.Position.Y.Offset

			if v6 and v6.PlaybackState == Enum.PlaybackState.Playing then
				v6:Cancel()
			end

			if not fn(current) then
				v24(UDim2.new(0, offset, 0, offset2))

				return
			end

			if current == nil then
				return
			end

			local parent = ref.current.Parent

			local v30 = v21()

			local absoluteSize = parent.AbsoluteSize

			local v31 = not (absoluteSize.X > v17:getValue()) and 0
				or math.clamp(offset, v30.X, absoluteSize.X - (v17:getValue() - v30.X))

			local v32 = not (absoluteSize.Y > v19:getValue()) and 0
				or math.clamp(offset2, v30.Y, absoluteSize.Y - (v19:getValue() - v30.Y))

			local udim = UDim2.new(0, v31, 0, v32)

			v24(udim)

			if flag2 then
				current.Position = udim
				return
			end

			v16(true)

			v6 = TweenService:Create(current, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
				Position = udim
			})
			assert(v6 ~= nil)
			v6.Completed:Connect(function(_)
				v16(false)
				v6 = nil
			end)
			v6:Play()
		end
	end, v29)

	local v31 = React.useCallback(function(_, p2)
		v5 = 0

		if p2.UserInputType == Enum.UserInputType.MouseButton1 or p2.UserInputType == Enum.UserInputType.Touch then
			if ref.current then
				ChromeAnalytics.default:onWindowTouchEnded(
					p.integration.id,
					Vector2.new(ref.current.AbsolutePosition.X, ref.current.AbsolutePosition.Y),
					fn(ref.current)
				)
			end

			local v31 = v3

			if FFlagKeepSideSheetOpenBesideMenu and ref2 and ref2.current then
				v31 = ref2.current
			end

			if v31.current then
				v31.current:Disconnect()
				v31.current = nil
				v4(false)
				Service:gesture(p.integration.id, nil)
				v30()
			end
		end
	end, FFlagKeepSideSheetOpenBesideMenu and { v30 } or {})

	local v32 = defineFastInt

	if FFlagKeepSideSheetOpenBesideMenu and v13 then
		v32 = InExperienceSideSheet.Constants.WindowBesideSideSheetDisplayOrder
	end

	local styleSheet = useStyleSheet()

	local createPortal = ReactRoblox.createPortal
	local createElement = React.createElement
	local v38 = {}
	v38.Name = Constants.WINDOW_HOST_GUI_NAME .. ":" .. p.integration.id
	local ignoreGuiInset

	if FFlagKeepSideSheetOpenBesideMenu then
		ignoreGuiInset = v13
	end

	v38.IgnoreGuiInset = ignoreGuiInset
	local enabled

	if FFlagKeepSideSheetOpenBesideMenu then
		enabled = not v14
	end

	v38.Enabled = enabled

	v38[React.Change.AbsoluteSize] = debounce(function()
		v30()
	end, 0.2)
	local displayOrder

	if FFlagTopBarSignalizeMenuOpen and v11 then
		displayOrder = v11:map(function(p2)
			return if p2 then -1 else v32
		end)
	else
		displayOrder = v12 and -1 or v32
	end

	v38.DisplayOrder = displayOrder

	v38.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local createElement2 = React.createElement
	local v43 = {
		Size = React.joinBindings({ v17, v19 }):map(function(list)
			v30(true)
			return UDim2.fromOffset(list[1], list[2])
		end),
		LayoutOrder = 1,
		ref = ref,
		BorderSizePixel = 0,
		AnchorPoint = 0,
		BackgroundTransparency = 1
	}
	local anchorPoint

	if p.integration.integration.windowAnchorPoint then
		anchorPoint = p.integration.integration.windowAnchorPoint
	end

	v43.AnchorPoint = anchorPoint
	return createPortal({
		Name = createElement("ScreenGui", v38, {
			WindowFrame = createElement2("Frame", v43, {
				WindowWrapper = React.createElement(
					"Frame",
					{
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundTransparency = 1,
						BorderSizePixel = 0
					},
					{
						Integration = p.integration.component(p) or nil,
						InputShield = React.createElement(Interactable, {
							ZIndex = 3,
							Size = UDim2.fromScale(1, 1),
							BackgroundTransparency = 1,
							Visible = visible
						}),
						InputWrapper = React.createElement("Frame", {
							ZIndex = 4,
							Size = UDim2.fromScale(1, 1),
							BackgroundTransparency = 1,
							[React.Event.InputBegan] = v28,
							[React.Event.InputEnded] = v31,
							[React.Event.MouseEnter] = v25,
							[React.Event.MouseLeave] = v26,
							[React.Event.Destroying] = v26
						})
					}
				)
			}),
			FoundationStyleLink = React.createElement("StyleLink", { StyleSheet = styleSheet })
		})
	}, CoreGui)
end
