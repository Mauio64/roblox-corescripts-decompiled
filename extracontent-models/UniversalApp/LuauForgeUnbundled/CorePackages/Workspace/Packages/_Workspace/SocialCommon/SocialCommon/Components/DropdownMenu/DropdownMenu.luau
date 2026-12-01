local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Cryo")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/FocusNavigationUtils")
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/InputHandlers")
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/ReactFocusNavigation")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Foundation")
local menu = Foundation.Menu
local inputSize = Foundation.Enums.InputSize
local popoverSide = Foundation.Enums.PopoverSide
local popoverAlign = Foundation.Enums.PopoverAlign

local udim = UDim.new(0, 300)

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function DropdownMenu(props)
	local isOpen = props.isOpen
	local onClose = props.onClose

	local v5 = React.useMemo(function()
		local v6 = {}
		v6[focusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				onClose()
				object:cancel()
			end)
		}

		return v6
	end, { onClose })

	local v6 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isFocusable = isOpen,
		isAutoFocusRoot = true,
		eventMap = navigateBacks,
		eventHandlers = v5
	})

	local v7 = React.useMemo(function()
		return Cryo.List.map(props.items, function(p2)
			local onActivated = p2.onActivated

			if onActivated then
				return Cryo.Dictionary.join(p2, {
					onActivated = function(p3)
						onClose()
						onActivated(p3)
					end
				})
			end

			return p2
		end)
	end, { props.items, onClose })

	if isOpen then
		return React.createElement(menu, {
			isOpen = props.isOpen,
			anchorRef = props.anchorRef,
			width = props.width or udim,
			size = props.size or inputSize.Medium,
			side = props.side or popoverSide.Bottom,
			align = props.align or popoverAlign.End,
			onPressedOutside = onClose,
			onActivated = onClose,
			ref = v6,
			items = v7
		})
	end

	return nil
end

return DropdownMenu
