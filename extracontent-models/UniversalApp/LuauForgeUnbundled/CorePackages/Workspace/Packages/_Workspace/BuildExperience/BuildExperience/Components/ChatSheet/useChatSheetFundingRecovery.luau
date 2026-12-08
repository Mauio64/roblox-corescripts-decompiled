local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useChatSessionCore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ModelPicker/ModelPickerTypes")
local useCreatorCreditChatUpsellViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/useCreatorCreditChatUpsellViewModel")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/BuildPillMenuPageHost")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local FFlagBuildExperienceAnswerForm = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAnswerForm")

local function useChatSheetFundingRecovery(data, p2, p3, p4, p5, p6)
	local state, setState = React.useState(false)
	local v5 = React.useCallback(function()
		local current = data.textBoxRef.current

		if current ~= nil then
			current.releaseFocus()
		end

		setState(true)
	end, { data.textBoxRef })
	local v6 = React.useCallback(function()
		setState(false)
	end, {})
	React.useEffect(function()
		setState(false)
	end, { p3, p5 })
	local currentSessionId = data.currentSessionId or p5

	if FFlagBuildExperienceAnswerForm and data.answerForm ~= nil then
		p6 = false
	elseif state and p3 ~= nil then
		p6 = false
	end

	local v7

	if FFlagBuildExperienceAdsAndRobuxTelemetry then
		v7 = React.useMemo(function()
			return {
				context = "chat_sheet_card",
				granularity = {
					universeId = p3,
					placeId = p4,
					conversationId = currentSessionId
				},
				isSurfaceVisible = p6
			}
		end, { p3, p4, currentSessionId, p6 })
	end

	local fundingFailure = data.fundingFailure
	local v9 = {
		namedTier = p2 and p2.selectedId == "advanced" and not (p2.internalTesting and p2.internalTesting.isSelected) and "advanced" or "default",
		isAssistantResponding = data.isAssistantResponding,
		outOfCreditsPromptFailureCount = 0,
		outOfCreditsPromptFailureReason = 0,
		onOpenCreatorCreditPage = 0,
		telemetry = 0
	}
	local v10 = if fundingFailure then fundingFailure.count else nil
	v9.outOfCreditsPromptFailureCount = v10
	local v11 = if fundingFailure then fundingFailure.reason else nil
	v9.outOfCreditsPromptFailureReason = v11

	if p3 == nil then
		v5 = nil
	end

	v9.onOpenCreatorCreditPage = v5
	v9.telemetry = v7
	return {
		card = useCreatorCreditChatUpsellViewModel(v9),
		page = state and p3 ~= nil and {
			activePage = {
				type = "creator-credit",
				entryContext = FFlagBuildExperienceAdsAndRobuxTelemetry and "chat_sheet_card" or nil
			},
			target = {
				universeId = p3,
				placeId = p4,
				sessionId = p5,
				isNewGameTarget = false
			},
			onClose = v6
		} or nil
	}
end

return useChatSheetFundingRecovery
