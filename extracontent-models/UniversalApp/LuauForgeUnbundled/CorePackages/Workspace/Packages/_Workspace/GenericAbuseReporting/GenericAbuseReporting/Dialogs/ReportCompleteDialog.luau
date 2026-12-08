local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/UIBlox")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/Localization").Hooks.useLocalization
local useLocalizedStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/LocalizationKeys/useLocalizedStrings")
local MODAL_POSITION_OFFSET = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/Common/MODAL_POSITION_OFFSET")
local getModalPlacement = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/Common/getModalPlacement")
local FFlagAbuseReportCenteredDialogs = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/Flags/FFlagAbuseReportCenteredDialogs")

local interactiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local buttonType = UIBlox.App.Button.Enum.ButtonType
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector

local function ReportCompleteDialog(props)
	local v5 = props.localizationKeys and useLocalization(props.localizationKeys) or useLocalizedStrings()
	local v6 = useLayerCollector()
	local absoluteSize = v6.absoluteSize

	local v7 = if FFlagAbuseReportCenteredDialogs then getModalPlacement(v6.insets.top, props.isCentered) else nil

	local createElement = React.createElement
	local v9 = {
		screenSize = Vector2.new(absoluteSize.X, absoluteSize.Y - v6.insets.top),
		title = v5.completeTitle,
		bodyText = v5.completeDescription,
		anchorPoint = 0,
		position = 0,
		buttonStackInfo = 0,
		middleContent = 0
	}
	local v10 = if FFlagAbuseReportCenteredDialogs then v7.anchorPoint else Vector2.new(0.5, 0)
	v9.anchorPoint = v10

	local v11 = if FFlagAbuseReportCenteredDialogs then v7.position else UDim2.new(0.5, 0, 0, v6.insets.top + MODAL_POSITION_OFFSET)
	v9.position = v11

	v9.buttonStackInfo = props.buttonStackInfo or {
		buttons = {
			{
				buttonType = buttonType.Secondary,
				props = { onActivated = props.onDismiss, text = v5.completeClose }
			}
		}
	}

	v9.middleContent = props.middleContent
	return createElement(interactiveAlert, v9)
end

return ReportCompleteDialog
