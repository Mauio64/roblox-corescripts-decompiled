local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Foundation")
local viewportVisibilityImpressionsDetector = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Impressions").ViewportVisibilityImpressionsDetector

local systemBanner = Foundation.SystemBanner

local function SduiSystemBanner(props)
	local ref = React.useRef(nil)
	local v5 = props.onView ~= nil

	local element = React.createElement(systemBanner, {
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
		ref = if v5 then ref else nil
	})

	if v5 then
		return React.createElement(React.Fragment, nil, {
			Banner = element,
			OnViewDetector = React.createElement(viewportVisibilityImpressionsDetector, {
				targetRef = ref,
				onImpression = props.onView
			})
		})
	end

	return element
end

return React.memo(SduiSystemBanner)
