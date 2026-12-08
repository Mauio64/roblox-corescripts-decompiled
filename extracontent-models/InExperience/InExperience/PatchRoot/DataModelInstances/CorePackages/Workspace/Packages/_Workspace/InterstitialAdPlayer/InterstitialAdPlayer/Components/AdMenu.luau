local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)

local Menu = Foundation.Menu
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local selectionGroup = {
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop
}
local AdMenu = {}

function AdMenu.Menu(props)
	local v = useLocalization({
		WhyThisAd = "CoreScripts.Ads.Label.WhyThisAd",
		ReportAd = "CoreScripts.Ads.Label.ReportAd"
	})

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isAutoFocusRoot = true,
		isFocusable = props.isOpen
	})

	local clone = table.clone(props.leadingItems or {})
	table.insert(clone, { id = "WhyThisAd", icon = "circle-i", text = v.WhyThisAd })
	table.insert(clone, { id = "ReportAd", icon = "flag", text = v.ReportAd })
	return React.createElement(Menu, {
		LayoutOrder = props.LayoutOrder,
		ref = ref,
		selectionGroup = selectionGroup,
		isOpen = props.isOpen,
		items = clone,
		size = InputSize.Large,
		side = props.side,
		align = props.align,
		onPressedOutside = props.onClose,
		onActivated = function(value)
			if value == "WhyThisAd" or value == "ReportAd" then
				props.onOpenOverlay(value)
			elseif typeof(value) == "string" and props.onLeadingItemActivated then
				props.onLeadingItemActivated(value)
			end
		end
	}, props.children)
end

function AdMenu.Backdrop(p)
	return React.createElement(View, {
		testId = p.testId,
		tag = "size-full",
		ZIndex = 4,
		onActivated = p.onClose,
		stateLayer = { affordance = StateLayerAffordance.None },
		selection = { Selectable = false }
	})
end

return AdMenu
