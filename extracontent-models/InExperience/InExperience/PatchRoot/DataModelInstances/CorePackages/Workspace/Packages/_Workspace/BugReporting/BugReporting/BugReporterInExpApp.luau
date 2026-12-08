local parent = script:FindFirstAncestor("BugReporting").Parent

local React = require(parent.React)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtils.FocusRoot

local BugReporterInExpContainer = require(script.Parent.BugReporterInExpContainer)
local BugReporterInExpResultModal = require(script.Parent.BugReporterInExpResultModal)
local GetInExpBugReportStore = require(script.Parent.Stores.GetInExpBugReportStore)

local function BugReporterInExpApp()
	local getInExpBugReportStore = GetInExpBugReportStore(false)
	local v = getInExpBugReportStore.useReportId()
	local v2 = getInExpBugReportStore.useResult()

	local content = nil

	if v == nil then
		if v2 ~= nil then
			content = React.createElement(BugReporterInExpResultModal, {
				succeeded = v2 == "succeeded",
				onClose = getInExpBugReportStore.dismissResult
			})
		end
	else
		content = React.createElement(BugReporterInExpContainer, {
			key = tostring(v),
			onClose = getInExpBugReportStore.close,
			onReportComplete = getInExpBugReportStore.showResult
		})
	end

	if content == nil then
		return nil
	end

	return React.createElement(
		FocusRoot,
		{
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
			isIsolated = true,
			isAutoFocusRoot = true
		},
		{ Content = content }
	)
end

return BugReporterInExpApp
