local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/FocusNavigationUtils")
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusRoot = FocusNavigationUtils.FocusRoot

local BugReporterInExpContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterInExpContainer")
local BugReporterInExpResultModal = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterInExpResultModal")
local GetInExpBugReportStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Stores/GetInExpBugReportStore")

local function BugReporterInExpApp()
	local v5 = GetInExpBugReportStore(false)
	local v6 = v5.useReportId()
	local v7 = v5.useResult()

	local v8 = nil

	if v6 == nil then
		if v7 ~= nil then
			v8 = React.createElement(BugReporterInExpResultModal, {
				succeeded = v7 == "succeeded",
				onClose = v5.dismissResult
			})
		end
	else
		v8 = React.createElement(BugReporterInExpContainer, {
			key = tostring(v6),
			onClose = v5.close,
			onReportComplete = v5.showResult
		})
	end

	if v8 == nil then
		return nil
	end

	return React.createElement(
		focusRoot,
		{
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isIsolated = true,
			isAutoFocusRoot = true
		},
		{ Content = v8 }
	)
end

return BugReporterInExpApp
