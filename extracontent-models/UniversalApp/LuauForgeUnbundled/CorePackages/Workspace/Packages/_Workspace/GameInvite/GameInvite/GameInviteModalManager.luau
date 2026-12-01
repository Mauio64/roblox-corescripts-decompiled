local Players = game:GetService("Players")
local SocialService = game:GetService("SocialService")
local ContextActionService = game:GetService("ContextActionService")

require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/gameInviteModalType")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Cryo")

local GameInviteAnalyticsManager = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/analytics/GameInviteAnalyticsManager")
local getCustomizedInvitePromptParams = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/getCustomizedInvitePromptParams")
local getCanSendAndCanCustomizeInvites = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/getCanSendAndCanCustomizeInvites")
local isTriggerDDI = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/gameInviteModalHelper").isTriggerDDI
local isTriggerGameMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/gameInviteModalHelper").isTriggerGameMenu
local ixpServiceWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/IxpServiceWrapper").IXPServiceWrapper
local FFlagGameInviteInExpUserListExposure = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Flags/FFlagGameInviteInExpUserListExposure")
local FStringGameInviteInExpIxpLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Flags/FStringGameInviteInExpIxpLayer")
local isGameInviteJoinForPioneerEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon").isGameInviteJoinForPioneerEnabled

game:DefineFastFlag("GameInviteModalAnalyticsEmptyEventContextFix", false)

local fFlagGameInviteOpenModalWithoutBlockingOnCanPrompt = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").FFlagGameInviteOpenModalWithoutBlockingOnCanPrompt
local fFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").FFlagKeepSideSheetOpenBesideMenu

local v5 = false

local class = {}
class.__index = class

function class.new()
	return (setmetatable({}, class))
end

class.ToggleGameInviteModalEvent = Instance.new("BindableEvent")
class.isModalOpen = false
class.openTrigger = nil
class.customParams = nil
class.placeId = nil
class.openSession = 0

local function openDeveloperInviteModalNonBlocking(object, data, p2)
	local openSession = object.openSession
	object.customParams = nil
	object.ToggleGameInviteModalEvent:Fire(true, false, data)

	ContextActionService:BindCoreAction("hideGameInviteModal", function(p3, p4)
		if p4 == Enum.UserInputState.Begin then
			object:closeModal()
		end
	end, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Backspace)

	task.spawn(function()
		local v6 = getCustomizedInvitePromptParams(p2, data.trigger, getCanSendAndCanCustomizeInvites)

		if not object.isModalOpen or object.openSession ~= openSession then
			return
		end

		object.customParams = v6

		if not v6 then
			object:closeModal()
			return
		end

		local v7 = not (v6.launchData == nil) and v6.launchData ~= ""
		local v8 = not (v6.promptMessage == nil) and v6.promptMessage ~= ""
		local v9 = not (v6.inviteMessageId == nil) and v6.inviteMessageId ~= ""

		if v7 or v8 or v9 then
			object.ToggleGameInviteModalEvent:Fire(true, false, Cryo.Dictionary.join(data, v6))
		end

		GameInviteAnalyticsManager:sendGameInviteModalEvent(data.trigger, {
			action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
			is_launch_data_provided = v7,
			is_prompt_customized = v8,
			is_invite_message_id_provided = v9,
			place_id = data.rootPlaceId
		})
	end)
end

function class:openModal(data, p2)
	if self.isModalOpen then
		if isTriggerDDI(data.trigger) then
			self:invokeGameInvitePromptClosed()
		end
	else
		self.isModalOpen = true

		if fFlagKeepSideSheetOpenBesideMenu then
			v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/inviteFriendsBesideSideSheet").isInviteFriendsClaimedBesideSideSheet()
		end

		if fFlagGameInviteOpenModalWithoutBlockingOnCanPrompt then
			self.openSession += 1
		end

		self.openTrigger = data.trigger

		self.placeId = data.rootPlaceId or tostring(game.PlaceId)

		if isTriggerDDI(data.trigger) and fFlagGameInviteOpenModalWithoutBlockingOnCanPrompt then
			openDeveloperInviteModalNonBlocking(self, data, p2)
			return
		end

		local v6 = false
		local v7 = false
		local v8 = false

		if isTriggerDDI(data.trigger) then
			self.ToggleGameInviteModalEvent:Fire(true, true, data)

			local v9 = getCustomizedInvitePromptParams(p2, data.trigger, getCanSendAndCanCustomizeInvites)
			self.customParams = v9

			if v9 then
				v6 = not (v9.launchData == nil) and v9.launchData ~= ""
				v7 = not (v9.promptMessage == nil) and v9.promptMessage ~= ""
				v8 = not (v9.inviteMessageId == nil) and v9.inviteMessageId ~= ""

				self.ToggleGameInviteModalEvent:Fire(true, false, Cryo.Dictionary.join(data, v9))

				if game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
					GameInviteAnalyticsManager:sendGameInviteModalEvent(data.trigger, {
						action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
						is_launch_data_provided = v6,
						is_prompt_customized = v7,
						is_invite_message_id_provided = v8,
						place_id = data.rootPlaceId,
						hideCloseButton = data.hideCloseButton
					})
				end
			else
				self:closeModal()
			end
		else
			self.ToggleGameInviteModalEvent:Fire(true, false, data)

			if FFlagGameInviteInExpUserListExposure and isTriggerGameMenu(data.trigger) and not isGameInviteJoinForPioneerEnabled() then
				ixpServiceWrapper:LogFlagLinkedUserLayerExposure(FStringGameInviteInExpIxpLayer)
			end

			if game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
				GameInviteAnalyticsManager:sendGameInviteModalEvent(data.trigger, {
					action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
					is_launch_data_provided = false,
					is_prompt_customized = false,
					is_invite_message_id_provided = false,
					place_id = data.rootPlaceId
				})
			end
		end

		if not game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
			GameInviteAnalyticsManager:sendGameInviteModalEvent(data.trigger, {
				action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
				is_launch_data_provided = v6,
				is_prompt_customized = v7,
				is_invite_message_id_provided = v8,
				place_id = data.rootPlaceId
			})
		end

		ContextActionService:BindCoreAction("hideGameInviteModal", function(p3, p4)
			if p4 == Enum.UserInputState.Begin then
				self:closeModal()
			end
		end, false, Enum.KeyCode.ButtonB, Enum.KeyCode.Backspace)
	end
end

function class:closeModal(p2)
	if self.isModalOpen then
		local v6 = false
		local v7 = false
		local v8 = false

		if isTriggerDDI(self.openTrigger) then
			if self.customParams then
				v6 = not (self.customParams.launchData == nil) and self.customParams.launchData ~= ""
				v7 = not (self.customParams.promptMessage == nil) and self.customParams.promptMessage ~= ""
				v8 = not (self.customParams.inviteMessageId == nil)
					and self.customParams.inviteMessageId ~= ""
			end

			self:invokeGameInvitePromptClosed()
		end

		GameInviteAnalyticsManager:sendGameInviteModalEvent(self.openTrigger, {
			action_type = GameInviteAnalyticsManager.ActionType.ModalClose,
			is_launch_data_provided = v6,
			is_prompt_customized = v7,
			is_invite_message_id_provided = v8,
			max_recipient_row_number = p2,
			place_id = self.placeId
		})

		ContextActionService:UnbindCoreAction("hideGameInviteModal")
		self.isModalOpen = false

		if fFlagGameInviteOpenModalWithoutBlockingOnCanPrompt then
			self.openSession += 1
		end

		self.openTrigger = nil
		self.placeId = nil

		if fFlagKeepSideSheetOpenBesideMenu then
			local v9 = v5
			v5 = false
			local inviteFriendsBesideSideSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/inviteFriendsBesideSideSheet")

			if v9 then
				inviteFriendsBesideSideSheet.releaseInviteFriendsBesideSideSheet()
			else
				inviteFriendsBesideSideSheet.dropInviteFriendsClaimBesideSideSheet()
			end
		end
	end

	self.ToggleGameInviteModalEvent:Fire(false)
end

function class:closeModalKeepingSideSheet()
	if self.isModalOpen and fFlagKeepSideSheetOpenBesideMenu then
		require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/inviteFriendsBesideSideSheet").dropInviteFriendsClaimBesideSideSheet()
	end

	self:closeModal()
end

function class.isGameModalOpen(p2)
	return p2.isModalOpen
end

function class:invokeGameInvitePromptClosed()
	if SocialService and Players.LocalPlayer then
		SocialService:InvokeGameInvitePromptClosed(Players.LocalPlayer, {})
	end
end

return class.new()
