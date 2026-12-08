local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger"):new("ConversationTopModalContainer")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/types")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local conversationTopModal = AppChatNetworking.Constants.ConversationTopModal
local ModalConfiguration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/ModalConfiguration")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useSelector
local getDeepValue2 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getDeepValue2")
local useRecordModalSeenWithDelay = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useRecordModalSeenWithDelay")
local modalSequence = AppChatNetworking.Constants.ModalSequence

local useRecordModalSequenceResponseForConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useRecordModalSequenceResponseForConversation")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useDispatch
local DismissedChatModal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/Actions/DismissedChatModal")
local useIsGuiInChatVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsGuiInChatVisible")

local ConversationBannerContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ConversationBanner/ConversationBannerContainer")

local SduiConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Sdui/SduiConstants")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SduiSharedUtilities")
local sduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig

local FIntAppChatModalSeenImpressionDelayMs = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FIntAppChatModalSeenImpressionDelayMs")

local v6 = {
	setModalHeight = function(p2) end
}

local modules = {
	[conversationTopModal.AddTrustedConnection] = ConversationBannerContainer,
	[conversationTopModal.TrustedConnectionRequest] = ConversationBannerContainer
}

local function ConversationTopModalContainer(p2)
	local union = Cryo.Dictionary.union(v6, p2)
	local v7 = useSelector(function(p3)
		return getDeepValue2(p3, `ChatAppReducer.Modals.conversationTopModals.{union.conversationId}`)
			or ModalConfiguration.default
	end)

	local modal_layout = v7.modal_layout
	local v8 = modules[v7.modal_variant]
	local v9 = useDispatch()
	local v10 = useRecordModalSequenceResponseForConversation(union.conversationId)

	local ref = React.useRef(nil)
	local v11 = useIsGuiInChatVisible(ref, { ref.current, v8 })

	local conversationTopModalConfigKey = SduiConstants.getConversationTopModalConfigKey(union.conversationId)
	local v12 = useComponentConfig(conversationTopModalConfigKey, SduiConstants.ConversationTopModalIdentifier)

	local v13 = v8 == nil and v12 ~= nil

	useRecordModalSeenWithDelay({
		modalSequence = modalSequence.ConversationTopModal,
		modalVariant = v7.modal_variant,
		actionToRecord = modal_layout.seen_record_action,
		delayMs = FIntAppChatModalSeenImpressionDelayMs,
		canRecordAction = v11 and v8 ~= nil,
		conversationId = union.conversationId
	})

	local v14 = React.useCallback(function()
		v10(
			v7.modal_layout.dismissed_record_action,
			modalSequence.ConversationTopModal,
			nil,
			v7.modal_variant
		):catch(function(p3)
			v5:warning(`Error in ConversationOverlayContainer {v7.modal_layout.id} -> RecordModalSequenceResponse: {tostring(p3)}`)
		end)
		v9(DismissedChatModal(AppChatNetworking.Constants.ModalSequence.ConversationTopModal, union.conversationId))
	end, {
		union.conversationId,
		v7.modal_layout.dismissed_record_action,
		v7.modal_variant,
		v10,
		v9
	})

	local v15 = React.useCallback(function(p3)
		union.setModalHeight(p3.AbsoluteSize.Y)
	end, { union.setModalHeight })

	local v16 = nil

	if v8 then
		v16 = React.createElement(v8, {
			conversationId = union.conversationId,
			modalVariant = v7.modal_variant,
			onDismissed = v14,
			bodyText = modal_layout.body and modal_layout.body.text,
			actionText = modal_layout.buttons and modal_layout.buttons[1] and modal_layout.buttons[1].text
		})
	elseif v13 then
		v16 = React.createElement(sduiFeatureEntryPoint, {
			configKey = conversationTopModalConfigKey,
			identifier = SduiConstants.ConversationTopModalIdentifier,
			appPage = SduiConstants.SurfaceKey,
			shouldDisplayLoading = false,
			shouldDisplayError = false
		})
	elseif v7.modal_variant ~= nil and v7.modal_variant ~= conversationTopModal.None then
		v5:warning(`Unsupported ConversationTopModal variant: {v7.modal_variant}`)
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v17 = {
		LayoutOrder = union.layoutOrder,
		onAbsoluteSizeChanged = v15,
		ref = 0,
		tag = "gui-objects-default auto-y size-full-0"
	}

	if v13 then
		ref = nil
	end

	v17.ref = ref
	return createElement(view, v17, { conversationTopModal = v16 })
end

return React.memo(ConversationTopModalContainer)
