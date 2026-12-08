local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/iMJ")
local module2 = require("@luauforge/bundled/iMu")
local module3 = require("@luauforge/bundled/iMv")
local module4 = require("@luauforge/bundled/iMK")
local module5 = require("@luauforge/bundled/iML")
local useIsSpatial = require("@luauforge/bundled/iMM").useIsSpatial
local useGroupHeaderBackAction = require("@luauforge/bundled/iMD").Hooks.useGroupHeaderBackAction

local iconButton = module3.IconButton
local menu = module3.Menu
local overlayProvider = module3.OverlayProvider
local buttonVariant = module3.Enums.ButtonVariant
local iconName = module3.Enums.IconName
local inputSize = module3.Enums.InputSize
local popoverAlign = module3.Enums.PopoverAlign
local focusNavigableSurfaceIdentifierEnum = module4.FocusNavigableSurfaceIdentifierEnum

local function getVROverlaySurfaceGui()
	local luaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

	if luaAppScreenGui then
		return luaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui")
	end

	return nil
end

local function GroupHeaderMenu(props)
	local v5 = module2.useState(function()
		return `group-header-menu-{HttpService:GenerateGUID(false)}`
	end)

	local v6 = module.useOverflowMenuOpen(v5)
	local ref = module2.useRef(nil)
	local v7 = useIsSpatial()
	local v8 = module2.useMemo(function()
		if not v7 then
			return nil
		end

		local luaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")

		if luaAppScreenGui then
			return (luaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui"))
		end

		return nil
	end, { v7 })

	local v9 = module2.useCallback(function()
		module.getOverflowMenuSignalStore().closeMenu(v5)
	end, { v5 })

	module2.useEffect(function()
		return v9
	end, { v9 })
	local onOpened = props.onOpened
	local v10 = module2.useCallback(function()
		if not v6 and onOpened then
			onOpened()
		end

		module.getOverflowMenuSignalStore().toggleMenu(v5)
	end, { v6, onOpened, v5 })

	local v11 = module5.useEarlyIsFocused()
	module2.useEffect(function()
		if not v11 then
			v9()
		end
	end, { v11, v9 })

	local v12 = module4.useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isAutoFocusRoot = true,
		isFocusable = v6
	})

	local v13 = v6 and not props.isDisabled
	local v14 = useGroupHeaderBackAction(`{v5}-back`, v13, v9, v12)

	local v15 = module2.useMemo(function()
		local v16 = {}

		for k, item in props.items do
			table.insert(v16, {
				id = item.id,
				text = item.text,
				onActivated = function()
					v9()
					item.onActivated()
				end
			})
		end

		return {
			{ items = v16 }
		}
	end, { props.items, v9 })

	return module2.createElement(
		module3.View,
		{
			tag = "auto-xy radius-medium bg-surface-0",
			LayoutOrder = props.layoutOrder,
			ref = ref
		},
		{
			Button = module2.createElement(iconButton, {
				icon = iconName.ThreeDotsHorizontal,
				variant = buttonVariant.Standard,
				size = inputSize.Medium,
				onActivated = v10,
				isDisabled = props.isDisabled,
				testId = "GroupHeader.OverflowMenu"
			}),
			Menu = module2.createElement(overlayProvider, { gui = v8 }, {
				Menu = module2.createElement(menu, {
					isOpen = v13,
					align = popoverAlign.End,
					anchorRef = ref,
					items = v15,
					onPressedOutside = v9,
					ref = v14,
					testId = props.testId,
					size = inputSize.Medium
				})
			})
		}
	)
end

return GroupHeaderMenu
