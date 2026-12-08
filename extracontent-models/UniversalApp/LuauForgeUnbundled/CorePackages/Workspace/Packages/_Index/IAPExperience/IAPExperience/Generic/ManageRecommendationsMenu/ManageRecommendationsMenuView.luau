local React = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Foundation")
local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/BuilderIcons")
require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/ReactFocusNavigation")

local FFlagPurchasePromptVLOPUpsellMenuFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Flags/FFlagPurchasePromptVLOPUpsellMenuFocusNavigation")

local v5 = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/FocusNavigationUtils") else nil

local v6 = if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/InputHandlers") else nil

local iconButton = Foundation.IconButton
local menu = Foundation.Menu
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize
local popoverAlign = Foundation.Enums.PopoverAlign
local popoverSide = Foundation.Enums.PopoverSide
local navigateBacks

if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
	navigateBacks = {}
	navigateBacks[Enum.KeyCode.ButtonB] = v5.FocusNavigationEventNameEnum.NavigateBack
	navigateBacks[Enum.KeyCode.Escape] = v5.FocusNavigationEventNameEnum.NavigateBack
else
	navigateBacks = nil
end

local function ManageRecommendationsMenuView(props)
	local v7

	if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
		local onDismiss = props.onDismiss
		local v8 = React.useMemo(function()
			local v9 = {}
			v9[v5.FocusNavigationEventNameEnum.NavigateBack] = {
				handler = v6.onRelease(function(object)
					onDismiss()
					object:cancel()
				end)
			}

			return v9
		end, { onDismiss })

		v7 = v5.useFocusRoot({
			surfaceIdentifier = v5.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isFocusable = props.isOpen,
			isAutoFocusRoot = true,
			eventMap = navigateBacks,
			eventHandlers = v8
		})
	end

	local v8 = {
		{
			id = "manage-recommendations",
			icon = BuilderIcons.Icon.Gear,
			text = props.label,
			onActivated = props.onItemActivated
		}
	}

	local createElement = React.createElement
	local v10 = {
		align = popoverAlign.End,
		items = v8,
		isOpen = props.isOpen,
		onPressedOutside = props.onDismiss,
		side = popoverSide.Bottom,
		size = inputSize.Medium,
		testId = "ManageRecommendationsMenuView",
		ref = 0
	}

	if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
		v7 = nil
	end

	v10.ref = v7
	return createElement(menu, v10, {
		Anchor = React.createElement(iconButton, {
			icon = BuilderIcons.Icon.ThreeDotsHorizontal,
			size = inputSize.Small,
			variant = buttonVariant.Utility,
			onActivated = props.onTriggerActivated,
			testId = "ManageRecommendationsMenuView-trigger",
			ref = props.triggerRef
		})
	})
end

return ManageRecommendationsMenuView
