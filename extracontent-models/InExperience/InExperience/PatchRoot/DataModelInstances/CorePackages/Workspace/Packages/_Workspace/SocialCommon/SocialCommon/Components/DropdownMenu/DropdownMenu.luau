local parent = script:FindFirstAncestor("SocialCommon").Parent

local React = require(parent.React)
local Cryo = require(parent.Cryo)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputHandlers = require(parent.InputHandlers)
require(parent.ReactFocusNavigation)

local Foundation = require(parent.Foundation)
local Menu = Foundation.Menu
local InputSize = Foundation.Enums.InputSize
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign

local udim = UDim.new(0, 300)

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function DropdownMenu(props)
	local isOpen = props.isOpen
	local onClose = props.onClose

	local eventHandlers = React.useMemo(function()
		local v = {}
		v[FocusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				onClose()
				object:cancel()
			end)
		}

		return v
	end, { onClose })

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isFocusable = isOpen,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	local items = React.useMemo(function()
		return Cryo.List.map(props.items, function(p)
			local onActivated = p.onActivated

			if onActivated then
				return Cryo.Dictionary.join(p, {
					onActivated = function(p2)
						onClose()
						onActivated(p2)
					end
				})
			end

			return p
		end)
	end, { props.items, onClose })

	if isOpen then
		return React.createElement(Menu, {
			isOpen = props.isOpen,
			anchorRef = props.anchorRef,
			width = props.width or udim,
			size = props.size or InputSize.Medium,
			side = props.side or PopoverSide.Bottom,
			align = props.align or PopoverAlign.End,
			onPressedOutside = onClose,
			onActivated = onClose,
			ref = ref,
			items = items
		})
	end

	return nil
end

return DropdownMenu
