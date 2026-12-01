local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/React")
local sduiFeatureEntryPoint = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SduiSharedUtilities").SduiFeatureEntryPoint

local Logger = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Logger")
local reportPromptImpression = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/reportPromptImpression")
local sendModalImpressionEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/ServerTriggeredModalImpressions").sendModalImpressionEvent

local FFlagPromptsActionEventLogging = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/Flags/FFlagPromptsActionEventLogging")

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

	return React.createElement(sduiFeatureEntryPoint, {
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
