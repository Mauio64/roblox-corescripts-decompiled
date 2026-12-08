local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/React")
local messageBus = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/MessageBus").MessageBus
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/t")
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/UniversalAppPolicy")

local promptsHandler = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler").PromptsHandler
local PromptsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsEntryPoint")
local isPinShortcutAvailable = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/isPinShortcutAvailable")
local isCustomAppEntryPointAutoJoinAvailable = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/isCustomAppEntryPointAutoJoinAvailable")
local isRecentInstall = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/isRecentInstall")
local getOsInfo = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/getOsInfo")
local consumeCoplaySession = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/consumeCoplaySession")
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/RobloxAppHooks").useLocalUserId
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags")

local fFlagEdpGameLeavePromptsPassPinShortcutAvailable = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags").FFlagEdpGameLeavePromptsPassPinShortcutAvailable

local fFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags").FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin
local fFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlags.FFlagAddPinExperienceTargetDestinationGUACPolicy

local defineFastFlag = game:DefineFastFlag("AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix", false)

local defineFastFlag2 = game:DefineFastFlag("PassInPinShortcutTargetDestinationToUpsellResolver", false)
local fFlagEdpGameLeavePromptsPassIsRecentInstall = SharedFlags.FFlagEdpGameLeavePromptsPassIsRecentInstall
local fFlagEdpGameLeavePromptsPassOsVersion = SharedFlags.FFlagEdpGameLeavePromptsPassOsVersion
local fFlagEdpGameLeavePromptsPassIsCoplaySession = SharedFlags.FFlagEdpGameLeavePromptsPassIsCoplaySession

local function EdpGameLeavePromptsHandler(p2)
	local state, setState = React.useState({ count = 0 })
	local count = state.count
	local coplaySession = state.coplaySession
	local v5 = React.useMemo(isPinShortcutAvailable, {})
	local v6 = React.useMemo(function()
		return fFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin and isCustomAppEntryPointAutoJoinAvailable()
	end, {})

	local v7 = if fFlagEdpGameLeavePromptsPassOsVersion then React.useMemo(getOsInfo, {}) else nil
	local v8 = if fFlagEdpGameLeavePromptsPassIsRecentInstall then useLocalUserId() else nil

	local v9 = not fFlagAddPinExperienceTargetDestinationGUACPolicy and "HomeScreen"
		or getAppFeaturePolicies().getPinExperienceTargetDestination()

	local v10 = React.useMemo(function()
		if p2.universeId == nil then
			return nil
		end

		local v11 = { universeId = p2.universeId }

		if fFlagEdpGameLeavePromptsPassPinShortcutAvailable then
			if defineFastFlag and fFlagAddPinExperienceTargetDestinationGUACPolicy then
				if v9 == "Desktop" then
					v11.isPinnedShortcutAvailableDesktop = tostring(v5)

					v11.isPinnedShortcutAvailable = "false"
				else
					v11.isPinnedShortcutAvailable = tostring(v5)
				end
			else
				v11.isPinnedShortcutAvailable = tostring(v5)
			end
		end

		if fFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin then
			v11.isCustomAppEntryPointAutoJoinAvailable = tostring(v6)
		end

		if fFlagEdpGameLeavePromptsPassOsVersion and v7 ~= nil then
			v11.osName = v7.osName
			v11.osMajorVersion = v7.osMajorVersion
		end

		if fFlagEdpGameLeavePromptsPassIsRecentInstall and count > 0 then
			v11.isRecentInstall = tostring(isRecentInstall(v8))
		end

		if fFlagEdpGameLeavePromptsPassIsCoplaySession and count > 0 then
			local v12

			if coplaySession == nil or coplaySession.universeId ~= v11.universeId then
				v12 = false
			else
				v12 = coplaySession.isCoplaySession
			end

			v11.isCoplaySession = tostring(v12)
		end

		if defineFastFlag2 and fFlagAddPinExperienceTargetDestinationGUACPolicy then
			v11.pinnedShortcutTargetDestination = getAppFeaturePolicies().getPinExperienceTargetDestination()
		end

		return v11
	end, { p2.universeId, v5, v6, v9, v8, count, coplaySession })

	React.useEffect(function()
		if not (p2.universeId ~= nil and (fFlagEdpGameLeavePromptsPassPinShortcutAvailable or v5)) then
			return
		end

		local subscriber = messageBus.Subscriber.new()
		local messageId = messageBus.getMessageId("Game", "onGameLeave")
		subscriber:subscribe({ mid = messageId, validateParams = t.table }, function()
			local universeId = p2.universeId

			local v11 = fFlagEdpGameLeavePromptsPassIsCoplaySession
				and { universeId = universeId, isCoplaySession = consumeCoplaySession(universeId) }
				or nil

			setState(function(p3)
				return {
					count = p3.count + 1,
					coplaySession = v11
				}
			end)
		end)

		return function()
			subscriber:unsubscribeWithMsgId(messageId)
		end
	end, { v5, p2.universeId })

	if count == 0 or v10 == nil then
		return nil
	end

	if fFlagEdpGameLeavePromptsPassPinShortcutAvailable or v5 then
		return React.createElement(promptsHandler, {
			key = "EdpPrompts" .. tostring(count),
			entryPoint = PromptsEntryPoint.ExperienceDetailsPageSessionEnd,
			clientAttributes = v10
		})
	end

	return nil
end

return EdpGameLeavePromptsHandler
