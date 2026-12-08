local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local MainViewRemoteOperationsPanel = require(script.Parent.MainViewRemoteOperationsPanel)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local voiceSetupFailedSet = { [VoiceDebugRoleConstants.EventName.VoiceSetupFailed] = true }

local function VoiceDebugRoleMessageLog(props)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local remoteOperations = props.remoteOperations or {}
	local viewerRole = props.viewerRole

	local mergeChronologically = MainViewRemoteOperationsPanel._mergeChronologically(
		remoteOperations.sent or {},
		remoteOperations.received or {}
	)

	local names = {}
	local items = {}

	for i = #mergeChronologically, 1, -1 do
		local v = mergeChronologically[i]
		names[#names + 1] = v.name

		if VoiceDebugRoleAccess.canSeeEvent(viewerRole, v.name) then
			items[#items + 1] = v
		end
	end

	local v

	if viewerRole == VoiceDebugViewerRole.Player then
		v = VoiceDebugRoleLabels.isReconnecting(names)
	else
		v = false
	end

	local v2

	if remoteOperations.sent == nil then
		v2 = false
	else
		v2 = remoteOperations.receivedCaptureEnabled ~= true
	end

	local text

	if v2 then
		text = VoiceDebugRoleConstants.Text.MessageCaptureOffBanner
	elseif v then
		text = VoiceDebugRoleConstants.Text.ReconnectingBanner
	end

	local LOG_ROW_HEIGHT = VoiceDebugRoleConstants.LOG_ROW_HEIGHT
	local v3

	if #items > 0 then
		v3 = math.min(#items * LOG_ROW_HEIGHT, VoiceDebugRoleConstants.MAX_MESSAGE_LOG_HEIGHT)
	else
		v3 = LOG_ROW_HEIGHT * VoiceDebugRoleConstants.EMPTY_LIST_ROW_COUNT
	end

	local createElement = Roact.createElement
	local v4 = {
		title = VoiceDebugRoleConstants.Text.MessageLogTitle,
		layoutOrder = props.layoutOrder
	}
	local banner

	if text then
		banner = Roact.createElement(InfoBanner, { layoutOrder = 1, text = text })
	end

	return createElement(CollapsibleSection, v4, {
		Banner = banner,
		List = Roact.createElement(VirtualList, {
			items = items,
			rowHeight = LOG_ROW_HEIGHT,
			renderItem = function(p, layoutOrder)
				local createElement2 = Roact.createElement
				local v5 = {
					text = VoiceDebugRoleLabels.labelForEvent(viewerRole, p.name),
					textColor = 0,
					layoutOrder = 0
				}
				local textColor

				if voiceSetupFailedSet[p.name] then
					textColor = Constants.Color.ErrorRed
				end

				v5.textColor = textColor
				v5.layoutOrder = layoutOrder
				return createElement2(VoiceDebugRoleLogRow, v5)
			end,
			size = UDim2.new(1, 0, 0, v3),
			layoutOrder = 2,
			emptyText = VoiceDebugRoleConstants.Text.NoMessagesYet
		})
	})
end

return VoiceDebugRoleMessageLog
