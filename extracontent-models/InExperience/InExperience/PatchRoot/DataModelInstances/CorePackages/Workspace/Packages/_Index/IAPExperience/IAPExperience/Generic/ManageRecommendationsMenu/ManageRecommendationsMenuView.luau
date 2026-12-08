local IAPExperience = script:FindFirstAncestor("IAPExperience")
local parent = IAPExperience.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local BuilderIcons = require(parent.BuilderIcons)
require(parent.ReactFocusNavigation)

local FFlagPurchasePromptVLOPUpsellMenuFocusNavigation = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellMenuFocusNavigation)
local FocusNavigationUtils

if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
	FocusNavigationUtils = require(parent.FocusNavigationUtils)
else
	FocusNavigationUtils = nil
end

local InputHandlers

if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
	InputHandlers = require(parent.InputHandlers)
else
	InputHandlers = nil
end

local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local navigateBacks

if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
	navigateBacks = {}
	navigateBacks[Enum.KeyCode.ButtonB] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
	navigateBacks[Enum.KeyCode.Escape] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
else
	navigateBacks = nil
end

local function ManageRecommendationsMenuView(props)
	local ref

	if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
		local onDismiss = props.onDismiss
		local eventHandlers = React.useMemo(function()
			local v = {}
			v[FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					onDismiss()
					object:cancel()
				end)
			}

			return v
		end, { onDismiss })

		ref = FocusNavigationUtils.useFocusRoot({
			surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isFocusable = props.isOpen,
			isAutoFocusRoot = true,
			eventMap = navigateBacks,
			eventHandlers = eventHandlers
		})
	end

	local items = {
		{
			id = "manage-recommendations",
			icon = BuilderIcons.Icon.Gear,
			text = props.label,
			onActivated = props.onItemActivated
		}
	}

	local createElement = React.createElement
	local v = {
		align = PopoverAlign.End,
		items = items,
		isOpen = props.isOpen,
		onPressedOutside = props.onDismiss,
		side = PopoverSide.Bottom,
		size = InputSize.Medium,
		testId = "ManageRecommendationsMenuView",
		ref = 0
	}

	if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
		ref = nil
	end

	v.ref = ref
	return createElement(Menu, v, {
		Anchor = React.createElement(IconButton, {
			icon = BuilderIcons.Icon.ThreeDotsHorizontal,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			onActivated = props.onTriggerActivated,
			testId = "ManageRecommendationsMenuView-trigger",
			ref = props.triggerRef
		})
	})
end

return ManageRecommendationsMenuView
