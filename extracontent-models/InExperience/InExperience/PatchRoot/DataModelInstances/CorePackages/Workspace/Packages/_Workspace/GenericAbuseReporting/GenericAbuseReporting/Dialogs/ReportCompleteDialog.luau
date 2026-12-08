local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local parent = GenericAbuseReporting.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local useLocalizedStrings = require(GenericAbuseReporting.LocalizationKeys.useLocalizedStrings)
local MODAL_POSITION_OFFSET = require(GenericAbuseReporting.Common.MODAL_POSITION_OFFSET)
local getModalPlacement = require(GenericAbuseReporting.Common.getModalPlacement)
local FFlagAbuseReportCenteredDialogs = require(GenericAbuseReporting.Flags.FFlagAbuseReportCenteredDialogs)

local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector

local function ReportCompleteDialog(props)
	local v = props.localizationKeys and useLocalization(props.localizationKeys) or useLocalizedStrings()
	local v2 = useLayerCollector()
	local absoluteSize = v2.absoluteSize
	local v3

	if FFlagAbuseReportCenteredDialogs then
		v3 = getModalPlacement(v2.insets.top, props.isCentered)
	end

	local createElement = React.createElement
	local v4 = {
		screenSize = Vector2.new(absoluteSize.X, absoluteSize.Y - v2.insets.top),
		title = v.completeTitle,
		bodyText = v.completeDescription,
		anchorPoint = 0,
		position = 0,
		buttonStackInfo = 0,
		middleContent = 0
	}
	local anchorPoint

	if FFlagAbuseReportCenteredDialogs then
		anchorPoint = v3.anchorPoint
	else
		anchorPoint = Vector2.new(0.5, 0)
	end

	v4.anchorPoint = anchorPoint
	local position

	if FFlagAbuseReportCenteredDialogs then
		position = v3.position
	else
		position = UDim2.new(0.5, 0, 0, v2.insets.top + MODAL_POSITION_OFFSET)
	end

	v4.position = position

	v4.buttonStackInfo = props.buttonStackInfo or {
		buttons = {
			{
				buttonType = ButtonType.Secondary,
				props = { onActivated = props.onDismiss, text = v.completeClose }
			}
		}
	}

	v4.middleContent = props.middleContent
	return createElement(InteractiveAlert, v4)
end

return ReportCompleteDialog
