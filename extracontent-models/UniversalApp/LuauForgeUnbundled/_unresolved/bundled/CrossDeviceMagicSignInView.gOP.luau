local module = require("@luauforge/bundled/gwp")
local module2 = require("@luauforge/bundled/gAm")
local module3 = require("@luauforge/bundled/gwc")
local module4 = require("@luauforge/bundled/gOQ")
local module5 = require("@luauforge/bundled/gOR")
local module6 = require("@luauforge/bundled/gOS")
local module7 = require("@luauforge/bundled/gOT")

local backgroundFill = module3.Components.BackgroundFill
local image = module2.Image
local text = module2.Text
local view = module2.View
local useTokens = module2.Hooks.useTokens
local useFocusOnMount = module7.useFocusOnMount
local focusNavigationEventNameEnum = module7.FocusNavigationEventNameEnum

local module8 = require("@luauforge/bundled/gOU")
local module9 = require("@luauforge/bundled/gOX")
local module10 = require("@luauforge/bundled/gOZ")
require("@luauforge/bundled/gOW")

local v5 = {
	landing = "Landing",
	credential = "Credential",
	["pick-account"] = "PickAccount"
}

local vector2 = Vector2.new(158, 116)
local vector2_2 = Vector2.new(965, 488)

local vector2_3 = Vector2.new(vector2.X + vector2_2.X, 676)

local function getFitScale(absoluteSize, scale, data)
	if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
		return 1
	end

	local v6 = Vector2.new(1280, 720) * scale
	local v7 = absoluteSize / 2
	local v8 = v6 / 2 - vector2 * scale
	local v9 = vector2_3 * scale - v6 / 2
	return (math.min(
		absoluteSize.X / v6.X,
		absoluteSize.Y / v6.Y,
		(v7.X - data.left) / v8.X,
		(v7.Y - data.top) / v8.Y,
		(v7.X - data.right) / v9.X,
		(v7.Y - data.bottom) / v9.Y
	))
end

local function linkSwitchAccount(p2, p3, p4)
	if type(p2.type) == "function" then
		return module.cloneElement(p2, { nextSelectionUp = p3, buttonRef = p4 })
	end

	return p2
end

local function renderNavigation(rows, scale, p2, focus)
	local flag = false
	local children = {}

	for k, item in rows do
		if item.kind == "divider" then
			children[item.key] = module.createElement(view, {
				LayoutOrder = k,
				Size = UDim2.new(1, 0, 0, 17 * scale),
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					SortOrder = Enum.SortOrder.LayoutOrder
				}
			}, {
				Line = module.createElement(view, {
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, scale),
					tag = "bg-shift-300"
				})
			})
		else
			local v6 = if not flag then p2 else nil
			local switchButton

			if item.key == "CreateAccount" then
				v6 = focus.bottomControlRef
				switchButton = focus.switchButton
			end

			children[item.key] = module.createElement(module10, {
				icon = item.icon,
				text = item.text,
				layoutOrder = k,
				isDisabled = item.isDisabled,
				onActivated = item.onActivated,
				testId = item.key,
				selectionRef = v6,
				nextSelectionDown = switchButton
			})
			flag = true
		end
	end

	return children
end

local function LandingContent(props)
	local scale = props.scale
	local v6 = useFocusOnMount(props.defaultRef)

	return module.createElement(module.Fragment, nil, {
		Title = module.createElement(text, {
			Position = UDim2.fromOffset(0, 88.81 * scale),
			Size = UDim2.new(1, 0, 0, 34 * scale),
			Text = props.card.title,
			tag = "text-heading-large text-align-x-left text-truncate-end content-emphasis"
		}),
		Body = module.createElement(text, {
			Position = UDim2.fromOffset(0, 126.81 * scale),
			Size = UDim2.new(1, 0, 0, 22 * scale),
			Text = props.card.body,
			tag = "text-body-large text-align-x-left text-truncate-end content-default"
		}),
		Navigation = module.createElement(view, {
			Position = UDim2.fromOffset(0, 176.81 * scale),
			Size = UDim2.new(1, 0, 0, 173 * scale),
			tag = "col gap-xsmall"
		}, renderNavigation(props.card.rows, scale, v6, props.focus))
	})
end

local function renderPage(props, scale, defaultRef, p2)
	local udim = UDim2.fromOffset(0, 73.81 * scale)
	local udim2 = UDim2.new(1, 0, 1, -73.81 * scale)

	if props.page == "credential" then
		local clone = table.clone(props.form)
		clone.Position = udim
		clone.Size = udim2
		clone.selectionRef = defaultRef
		clone.bottomControlRef = p2.bottomControlRef
		clone.nextSelectionDown = p2.switchButton
		return module.createElement(module9, clone)
	else
		if props.page ~= "pick-account" then
			return module.createElement(LandingContent, {
				card = props,
				scale = scale,
				defaultRef = defaultRef,
				focus = p2
			})
		end

		local clone = table.clone(props.accountList)
		clone.Position = udim
		clone.Size = udim2
		clone.selectionRef = defaultRef
		clone.bottomControlRef = p2.bottomControlRef
		clone.nextSelectionDown = p2.switchButton
		return module.createElement(module8, clone)
	end
end

local function CrossDeviceMagicSignInView(props)
	local v6 = useTokens()
	local scale = v6.Config.UI.Scale
	local ref = module.useRef(nil)
	local ref2 = module.useRef(nil)
	local v7 = {
		bottomControlRef = module.useCallback(function(current)
			ref.current = current
		end, {}),
		switchButton = ref2
	}

	local v8 = module5.useSignalState(function(p2)
		return module4.GetDisplayStore(p2).getDeviceSafePadding(p2)
	end)

	local v9, v10 = module.useBinding(1)

	local v11 = module.useCallback(function(p2)
		v10(getFitScale(p2.AbsoluteSize, scale, v8))
	end, { scale, v8 })

	local vector2_4 = Vector2.new(1280 * scale, 720 * scale)
	local card = props.card
	local v12

	if props.renderQrPane ~= nil then
		v12 = props.renderQrPane(props.onQuickSignInApproved, props.quickSignInErrorText)
	end

	local ref3 = module.useRef(props.onBack)
	ref3.current = props.onBack
	local v13 = module.useCallback(function(object)
		local current = ref3.current

		if current == nil then
			return
		end

		local eventData = object.eventData

		if eventData ~= nil and eventData.UserInputState == Enum.UserInputState.End then
			current()
		end

		object:cancel()
	end, { ref3 })

	local v14 = module6.useEventHandler(focusNavigationEventNameEnum.NavigateBack, v13)

	local v15 = {
		Wordmark = module.createElement(image, {
			Image = "rbxasset://textures/ui/LuaApp/graphic/Auth/logo_white_1x.png",
			ScaleType = Enum.ScaleType.Stretch,
			Size = UDim2.fromOffset(140 * scale, 25.81 * scale),
			imageStyle = v6.Color.Content.Emphasis,
			testId = "CrossDeviceMagicSignInWordmark"
		})
	}

	v15[v5[card.page]] = renderPage(card, scale, props.defaultRef, v7)

	local createElement = module.createElement
	local v17 = {
		Position = UDim2.fromOffset(-v8.left, -v8.top),
		Size = UDim2.new(1, v8.left + v8.right, 1, v8.top + v8.bottom),
		onAbsoluteSizeChanged = v11,
		ref = props.containerRef,
		tag = "clip",
		testId = "CrossDeviceMagicSignIn"
	}

	local v18 = {
		Background = module.createElement(view, { ZIndex = 1, tag = "size-full" }, {
			Art = module.createElement(backgroundFill, {
				Image = "rbxasset://textures/ui/LuaApp/graphic/Auth/GridBackground_05202026.jpg"
			})
		}),
		Scrim = module.createElement(view, {
			ZIndex = 2,
			backgroundStyle = v6.Color.Common.Backdrop,
			tag = "size-full"
		}),
		Canvas = 0
	}

	local createElement2 = module.createElement
	local v20 = {
		ref = v14,
		Size = UDim2.fromOffset(vector2_4.X, vector2_4.Y),
		tag = "position-center-center anchor-center-center",
		ZIndex = 3,
		scale = v9,
		testId = "CrossDeviceMagicSignInCanvas"
	}

	local createElement3 = module.createElement
	local v23 = {
		Position = UDim2.fromOffset(vector2.X * scale, vector2.Y * scale),
		Size = UDim2.fromOffset(vector2_2.X * scale, vector2_2.Y * scale),
		tag = "radius-large clip bg-surface-0",
		testId = "CrossDeviceMagicSignInCard"
	}

	local v24 = {
		LeftColumn = module.createElement(view, {
			Position = UDim2.fromOffset(40 * scale, 40 * scale),
			Size = UDim2.fromOffset(402 * scale, 408 * scale)
		}, v15),
		Divider = 0,
		QRColumn = 0
	}

	local v25 = if v12 ~= nil then module.createElement(view, {
		Position = UDim2.fromOffset(482 * scale, 40 * scale),
		Size = UDim2.fromOffset(scale, 408 * scale),
		tag = "bg-shift-300"
	}) else nil
	v24.Divider = v25

	local v26 = if v12 ~= nil then module.createElement(view, {
		Position = UDim2.fromOffset(523 * scale, 40 * scale),
		Size = UDim2.fromOffset(402 * scale, 408 * scale),
		testId = "CrossDeviceMagicSignInQRColumn"
	}, { Pane = v12 }) else nil
	v24.QRColumn = v26
	local v21 = { Card = createElement3(view, v23, v24), SwitchAccount = 0 }
	local v27

	if props.switchAccount ~= nil then
		local createElement4 = module.createElement
		local v29 = {
			Position = UDim2.fromOffset(0, 628 * scale),
			Size = UDim2.new(1, 0, 0, 48 * scale),
			tag = "row align-x-center align-y-center"
		}

		local switchAccount = props.switchAccount

		if type(switchAccount.type) == "function" then
			switchAccount = module.cloneElement(switchAccount, {
				nextSelectionUp = ref,
				buttonRef = ref2
			})
		end

		v27 = createElement4(view, v29, { Content = switchAccount })
	end

	v21.SwitchAccount = v27
	v18.Canvas = createElement2(view, v20, v21)
	return createElement(view, v17, v18)
end

return CrossDeviceMagicSignInView
