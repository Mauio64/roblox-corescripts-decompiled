local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local parent = ServerTriggeredModals.Parent

local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint

local Logger = require(ServerTriggeredModals.Logger)
local reportPromptImpression = require(ServerTriggeredModals.reportPromptImpression)
local ServerTriggeredModalImpressions = require(parent.ServerTriggeredModalImpressions)
local sendModalImpressionEvent = ServerTriggeredModalImpressions.sendModalImpressionEvent

local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)

local function PromptsContainer(props)
	local modalId = props.modalId
	local modalType = props.modalType

	React.useEffect(function()
		if modalId and modalType then
			reportPromptImpression(modalType, modalId):catch(function()
				Logger:warning("Failed to report prompt impression")
			end)
			sendModalImpressionEvent(modalId, modalType)
		end
	end, { modalId, modalType })

	return React.createElement(SduiFeatureEntryPoint, {
		configKey = props.configKey,
		identifier = props.modalId,
		appPage = props.appPage,
		additionalAnalyticsData = FFlagPromptsActionEventLogging and {
			promptInstanceId = modalId or nil
		} or nil,
		shouldDisplayLoading = false,
		shouldDisplayError = false
	})
end

return React.memo(PromptsContainer)
