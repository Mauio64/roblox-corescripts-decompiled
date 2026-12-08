local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local parent = GameJoinCard.Parent

local Foundation = require(parent.Foundation)
local SocialCommon = require(parent.SocialCommon)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local UserCtaCommon = require(parent.UserCtaCommon)
local UserCtaAction = UserCtaCommon.Enums.UserCtaAction

local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local NotificationType = RobloxAppEnums.NotificationType

local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local FFlagMobileGameJoinCardServerChatWithName = require(GameJoinCard.Flags.FFlagMobileGameJoinCardServerChatWithName)
local AnalyticsConstants = require(GameJoinCard.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)
require(script.Parent.Types)
local getTelemetryFields = require(script.Parent.getTelemetryFields)

return {
	[UserCtaAction.Chat] = function(data)
		local v = {
			id = UserCtaAction.Chat,
			variant = ButtonVariant.Standard,
			inputSize = InputSize.Medium,
			width = UDim.new(1, 0),
			text = 0,
			onActivated = 0
		}
		local text

		if FFlagMobileGameJoinCardServerChatWithName then
			text = data.localized.chatWithName or data.localized[UserCtaAction.Chat]
		else
			text = data.localized[UserCtaAction.Chat]
		end

		v.text = text

		function v.onActivated()
			if data.userId == "" then
				return
			end

			useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.Chat, getTelemetryFields(data))

			if FFlagGameJoinCardChatEntryPoint then
				data.dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
			end

			data.guiService:BroadcastNotification(data.userId, NotificationType.LAUNCH_CONVERSATION)
		end

		return v
	end
}
