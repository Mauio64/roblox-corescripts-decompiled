local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local function visibleOperations(operations, viewerRole: string)
	local result = {}

	for _, item in operations do
		if
			not VoiceDebugRoleAccess.canSeeOperation(viewerRole, item.operationType)
			or VoiceDebugRoleAccess.canSeeOperationSummary(viewerRole, item.operationType)
		then
			continue
		end

		result[#result + 1] = item
	end

	table.sort(result, function(a, b): boolean
		return a.timestampSeconds > b.timestampSeconds
	end)

	return result
end

local function labelRows(items, viewerRole: string)
	local v = nil
	local result = {}

	for _, item in items do
		local labelForOperation = VoiceDebugRoleLabels.labelForOperation(viewerRole, item.operationType, item.name)

		if viewerRole ~= VoiceDebugViewerRole.Player or labelForOperation ~= v then
			result[#result + 1] = labelForOperation
		end

		v = labelForOperation
	end

	return result
end

local function SummaryRow(props)
	local v = VoiceDebugRoleConstants.SUMMARY_VALUE_WIDTH + VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH + VoiceDebugRoleConstants.SUMMARY_COLUMN_GAP

	return Roact.createElement(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
			LayoutOrder = props.layoutOrder,
			BackgroundTransparency = 1
		},
		{
			Label = Roact.createElement(CellLabel, {
				text = props.label,
				size = UDim2.new(1, -v, 1, 0),
				pos = UDim2.new(0, 0, 0, 0),
				textTruncate = Enum.TextTruncate.AtEnd
			}),
			Count = Roact.createElement("TextLabel", {
				Text = string.format(VoiceDebugRoleConstants.Text.CountFormat, props.summary.count),
				Size = UDim2.new(0, VoiceDebugRoleConstants.SUMMARY_VALUE_WIDTH, 1, 0),
				Position = UDim2.new(1, -v, 0, 0),
				Font = Constants.Font.MainWindowBold,
				TextSize = Constants.DefaultFontSize.MainWindow,
				TextColor3 = Constants.Color.Text,
				TextXAlignment = Enum.TextXAlignment.Right,
				BackgroundTransparency = 1
			}),
			Rate = Roact.createElement("TextLabel", {
				Text = string.format(VoiceDebugRoleConstants.Text.RateFormat, props.summary.perMinute),
				Size = UDim2.new(0, VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH, 1, 0),
				Position = UDim2.new(1, -VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH, 0, 0),
				Font = Constants.Font.MainWindow,
				TextSize = Constants.DefaultFontSize.MainWindow,
				TextColor3 = Constants.Color.BorderGray,
				TextXAlignment = Enum.TextXAlignment.Right,
				BackgroundTransparency = 1
			})
		}
	)
end

local function VoiceDebugRoleClientActivity(props)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local remoteOperations = props.remoteOperations or {}
	local operations = remoteOperations.operations or {}
	local viewerRole = props.viewerRole

	local children = {}

	for k, v in VoiceDebugRoleAccess.getSummarizedOperationOrder() do
		if VoiceDebugRoleAccess.canSeeOperationSummary(viewerRole, v) then
			children[v] = Roact.createElement(SummaryRow, {
				label = VoiceDebugOperationLabels.labelForOperationType(v),
				summary = VoiceDebugRoleDerived.summarizeOperations(operations, v, remoteOperations.nativeNowSeconds),
				layoutOrder = k
			})
		end
	end

	local v

	if remoteOperations.operations == nil then
		v = false
	else
		v = remoteOperations.opQueueCaptureEnabled ~= true
	end

	local items = labelRows(visibleOperations(operations, viewerRole), viewerRole)
	local LOG_ROW_HEIGHT = VoiceDebugRoleConstants.LOG_ROW_HEIGHT
	local v2

	if #items > 0 then
		v2 = math.min(#items * LOG_ROW_HEIGHT, VoiceDebugRoleConstants.MAX_ACTIVITY_LIST_HEIGHT)
	else
		v2 = LOG_ROW_HEIGHT * VoiceDebugRoleConstants.EMPTY_LIST_ROW_COUNT
	end

	local createElement = Roact.createElement
	local v3 = {
		title = VoiceDebugRoleConstants.Text.ClientActivityTitle,
		layoutOrder = props.layoutOrder
	}
	local captureNotice

	if v then
		captureNotice = Roact.createElement(InfoBanner, {
			layoutOrder = 0,
			text = VoiceDebugRoleConstants.Text.ActivityCaptureOffBanner
		})
	end

	local summary

	if next(children) ~= nil then
		summary = Roact.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1,
				BackgroundTransparency = 1
			},
			{
				UIListLayout = Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				Rows = Roact.createFragment(children)
			}
		)
	end

	return createElement(CollapsibleSection, v3, {
		CaptureNotice = captureNotice,
		Summary = summary,
		List = Roact.createElement(VirtualList, {
			items = items,
			rowHeight = LOG_ROW_HEIGHT,
			renderItem = function(text, layoutOrder)
				return Roact.createElement(VoiceDebugRoleLogRow, {
					text = text,
					layoutOrder = layoutOrder
				})
			end,
			size = UDim2.new(1, 0, 0, v2),
			layoutOrder = 2,
			emptyText = VoiceDebugRoleConstants.Text.NoActivityYet
		})
	})
end

return VoiceDebugRoleClientActivity
