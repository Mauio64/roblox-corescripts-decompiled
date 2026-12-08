local parent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local React = require(parent.React)
local MessageBus = require(parent.MessageBus)
local messageBus = MessageBus.MessageBus
local t = require(parent.t)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local PromptsHandler = require(script.Parent.PromptsHandler)
local promptsHandler = PromptsHandler.PromptsHandler
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local isPinShortcutAvailable = require(script.Parent.isPinShortcutAvailable)
local isCustomAppEntryPointAutoJoinAvailable = require(script.Parent.isCustomAppEntryPointAutoJoinAvailable)
local isRecentInstall = require(script.Parent.isRecentInstall)
local getOsInfo = require(script.Parent.getOsInfo)
local consumeCoplaySession = require(script.Parent.consumeCoplaySession)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

local SharedFlags = require(parent.SharedFlags)

local SharedFlags2 = require(parent.SharedFlags)
local FFlagEdpGameLeavePromptsPassPinShortcutAvailable = SharedFlags2.FFlagEdpGameLeavePromptsPassPinShortcutAvailable

local SharedFlags3 = require(parent.SharedFlags)
local FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin = SharedFlags3.FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin
local FFlagAddPinExperienceTargetDestinationGUACPolicy = SharedFlags.FFlagAddPinExperienceTargetDestinationGUACPolicy

local defineFastFlag = game:DefineFastFlag("AvoidShowingMobileUpsellDialogOnDesktopHackyLuaFix", false)

local defineFastFlag2 = game:DefineFastFlag("PassInPinShortcutTargetDestinationToUpsellResolver", false)
local FFlagEdpGameLeavePromptsPassIsRecentInstall = SharedFlags.FFlagEdpGameLeavePromptsPassIsRecentInstall
local FFlagEdpGameLeavePromptsPassOsVersion = SharedFlags.FFlagEdpGameLeavePromptsPassOsVersion
local FFlagEdpGameLeavePromptsPassIsCoplaySession = SharedFlags.FFlagEdpGameLeavePromptsPassIsCoplaySession

local function EdpGameLeavePromptsHandler(p)
	local state, setState = React.useState({ count = 0 })
	local count = state.count
	local coplaySession = state.coplaySession
	local v = React.useMemo(isPinShortcutAvailable, {})
	local v2 = React.useMemo(function()
		return FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin and isCustomAppEntryPointAutoJoinAvailable()
	end, {})
	local v3

	if FFlagEdpGameLeavePromptsPassOsVersion then
		v3 = React.useMemo(getOsInfo, {})
	else
		v3 = nil
	end

	local v4

	if FFlagEdpGameLeavePromptsPassIsRecentInstall then
		v4 = useLocalUserId()
	else
		v4 = nil
	end

	local v5 = not FFlagAddPinExperienceTargetDestinationGUACPolicy and "HomeScreen"
		or getAppFeaturePolicies().getPinExperienceTargetDestination()

	local clientAttributes = React.useMemo(function()
		if p.universeId == nil then
			return nil
		end

		local v6 = { universeId = p.universeId }

		if FFlagEdpGameLeavePromptsPassPinShortcutAvailable then
			if defineFastFlag and FFlagAddPinExperienceTargetDestinationGUACPolicy then
				if v5 == "Desktop" then
					v6.isPinnedShortcutAvailableDesktop = tostring(v)

					v6.isPinnedShortcutAvailable = "false"
				else
					v6.isPinnedShortcutAvailable = tostring(v)
				end
			else
				v6.isPinnedShortcutAvailable = tostring(v)
			end
		end

		if FFlagEdpGameLeavePromptsPassCustomAppEntryPointAutoJoin then
			v6.isCustomAppEntryPointAutoJoinAvailable = tostring(v2)
		end

		if FFlagEdpGameLeavePromptsPassOsVersion and v3 ~= nil then
			v6.osName = v3.osName
			v6.osMajorVersion = v3.osMajorVersion
		end

		if FFlagEdpGameLeavePromptsPassIsRecentInstall and count > 0 then
			v6.isRecentInstall = tostring(isRecentInstall(v4))
		end

		if FFlagEdpGameLeavePromptsPassIsCoplaySession and count > 0 then
			local v7

			if coplaySession == nil or coplaySession.universeId ~= v6.universeId then
				v7 = false
			else
				v7 = coplaySession.isCoplaySession
			end

			v6.isCoplaySession = tostring(v7)
		end

		if defineFastFlag2 and FFlagAddPinExperienceTargetDestinationGUACPolicy then
			v6.pinnedShortcutTargetDestination = getAppFeaturePolicies().getPinExperienceTargetDestination()
		end

		return v6
	end, { p.universeId, v, v2, v5, v4, count, coplaySession })

	React.useEffect(function()
		if not (p.universeId ~= nil and (FFlagEdpGameLeavePromptsPassPinShortcutAvailable or v)) then
			return
		end

		local subscriber = messageBus.Subscriber.new()
		local messageId = messageBus.getMessageId("Game", "onGameLeave")
		subscriber:subscribe({ mid = messageId, validateParams = t.table }, function()
			local universeId = p.universeId

			local coplaySession2 = FFlagEdpGameLeavePromptsPassIsCoplaySession
				and {
					universeId = universeId,
					isCoplaySession = consumeCoplaySession(universeId)
				}
				or nil

			setState(function(p2)
				return {
					count = p2.count + 1,
					coplaySession = coplaySession2
				}
			end)
		end)

		return function()
			subscriber:unsubscribeWithMsgId(messageId)
		end
	end, { v, p.universeId })

	if count == 0 or clientAttributes == nil then
		return nil
	end

	if FFlagEdpGameLeavePromptsPassPinShortcutAvailable or v then
		return React.createElement(promptsHandler, {
			key = "EdpPrompts" .. tostring(count),
			entryPoint = PromptsEntryPoint.ExperienceDetailsPageSessionEnd,
			clientAttributes = clientAttributes
		})
	end

	return nil
end

return EdpGameLeavePromptsHandler
