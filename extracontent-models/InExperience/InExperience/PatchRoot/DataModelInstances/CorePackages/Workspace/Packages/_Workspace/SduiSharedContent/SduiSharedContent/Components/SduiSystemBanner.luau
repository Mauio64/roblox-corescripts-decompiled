local parent = script:FindFirstAncestor("SduiSharedContent").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Impressions = require(parent.Impressions)
local ViewportVisibilityImpressionsDetector = Impressions.ViewportVisibilityImpressionsDetector

local SystemBanner = Foundation.SystemBanner

local function SduiSystemBanner(props)
	local ref = React.useRef(nil)
	local v = props.onView ~= nil

	local createElement = React.createElement
	local v2 = {
		severity = props.severity,
		variant = props.variant,
		title = props.title,
		description = props.description,
		actions = props.actions,
		onClose = props.onClose,
		AnchorPoint = props.anchorPoint,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		Visible = props.visible,
		ZIndex = props.zIndex,
		testId = props.testId,
		ref = 0
	}
	local ref2

	if v then
		ref2 = ref
	end

	v2.ref = ref2
	local element = createElement(SystemBanner, v2)

	if v then
		return React.createElement(React.Fragment, nil, {
			Banner = element,
			OnViewDetector = React.createElement(ViewportVisibilityImpressionsDetector, {
				targetRef = ref,
				onImpression = props.onView
			})
		})
	end

	return element
end

return React.memo(SduiSystemBanner)
