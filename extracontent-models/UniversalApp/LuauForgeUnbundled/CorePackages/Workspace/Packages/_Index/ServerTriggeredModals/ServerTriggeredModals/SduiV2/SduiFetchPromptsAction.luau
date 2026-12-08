local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/CentralOverlay")
local NotificationsUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/NotificationsUpsell")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/Promise")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/RobloxAppEnums")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SduiCoreSystem")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SduiSharedUtilities")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags")

local fetchPrompts = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/fetchPrompts")
local PromptsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsEntryPoint")
local PromptStyle = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptStyle")
local getEntryPointSurfaceConfig = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler/getEntryPointSurfaceConfig")

local centralOverlayType = RobloxAppEnums.CentralOverlayType
local setCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local fFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local fFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local defineFastInt = game:DefineFastInt("FetchPromptsActionTimeoutMs", 2000)

local appEventRsvpGoingsByAppEventRsvpGoing = {
	[PromptsEntryPoint.AppEventRsvpGoing] = PromptsEntryPoint.AppEventRsvpGoing
}

local v5 = {}

function v5._buildPushPermissionClientAttributes()
	return NotificationsUpsell.PushPermissionClientAttributes.build()
end

local function reportInvalidParam(p2, p3, p4)
	p2.dependencies.logger.reportError(
		sduiErrorType.InvalidActionParams,
		{ name = "FetchPrompts", message = p3, propName = p4 },
		p2.appPage
	)
end

local function readClientAttributes(clientAttributes)
	if clientAttributes == nil then
		return {}
	end

	if typeof(clientAttributes) ~= "table" then
		return nil
	end

	local result = {}

	for k, item in clientAttributes do
		local typeName = typeof(item)

		if
			typeof(k) ~= "string"
			or typeName ~= "string" and typeName ~= "number" and typeName ~= "boolean"
		then
			return nil
		end

		result[k] = tostring(item)
	end

	return result
end

local function getAttributes(p2, p3)
	if p3 then
		return v5._buildPushPermissionClientAttributes():andThen(function(items)
			if next(items) == nil then
				return nil
			end

			local clone = table.clone(p2)

			for k, item in items do
				clone[k] = item
			end

			return clone
		end)
	end

	return Promise.resolve(p2)
end

local function findStoredEntry(configKey, p2)
	local data = getSduiApiStore().getData(configKey).data(false)

	if data == nil then
		return nil
	end

	for k, v6 in data do
		if typeof(v6) == "table" and v6.identifier == p2 then
			return v6
		end
	end

	return nil
end

local function isPromptModalOpen(p2, p3)
	local v6 = false
	p2.dependencies.dispatch(function(object)
		local centralOverlay = object:getState().CentralOverlay
		v6 = centralOverlay ~= nil
			and centralOverlay.OverlayType == centralOverlayType.SduiPromptModal
			and centralOverlay.Arguments ~= nil
			and centralOverlay.Arguments.configKey == p3
	end)
	return v6
end

local function openModalIfNoOverlay(p2, p3)
	local modalIfNoOverlay = false
	p2.dependencies.dispatch(function(object)
		local centralOverlay = object:getState().CentralOverlay

		if centralOverlay ~= nil and centralOverlay.OverlayType ~= nil then
			return
		end

		object:dispatch(setCentralOverlay(centralOverlayType.SduiPromptModal, p3))
		modalIfNoOverlay = true
	end)
	return modalIfNoOverlay
end

local function fetchAndOpen(p2, result, p3, includePushPermissionClientAttributes, p4)
	local configKey = result.configKey
	local v6

	if includePushPermissionClientAttributes then
		v6 = v5._buildPushPermissionClientAttributes():andThen(function(items)
			if next(items) == nil then
				return nil
			end

			local clone = table.clone(p3)

			for k, item in items do
				clone[k] = item
			end

			return clone
		end)
	else
		v6 = Promise.resolve(p3)
	end

	local v7 = v6:andThen(function(p5)
		if p5 == nil then
			return false
		end

		local identifier = nil
		return fetchPrompts({
			entryPoint = p2,
			surfaceKey = result.surfaceKey,
			configKey = configKey,
			clearOnEmptyResponse = true,
			allowNoConfigsBuilt = fFlagSduiAllowNoConfigsBuilt and true or nil,
			loadTimer = sduiLoadTimer.createLoadTimer(configKey),
			clientAttributes = p5,
			replaceOnFetch = nil,
			promptStyles = { PromptStyle.Modal }
		}, true, function(items)
			for k, item in items do
				if item.category == PromptStyle.Modal and item.identifier ~= nil then
					identifier = item.identifier
					break
				end
			end
		end):andThen(function()
			local v8 = identifier

			if v8 == nil then
				return false
			end

			return Promise.new(function(callback)
				task.defer(callback)
			end):andThen(function()
				local storedEntry = findStoredEntry(configKey, v8)

				if
					storedEntry == nil
					or storedEntry.robloxComponentType == nil
					or storedEntry.config == nil
					or storedEntry.title == nil
				then
					return false
				end

				local v10 = {
					configKey = configKey,
					appPage = p4.appPage or result.appPage,
					modalId = v8,
					modalType = 0
				}

				local v11 = if fFlagPromptsImpressionUsesTitle then storedEntry.title else storedEntry.robloxComponentType
				v10.modalType = v11
				local v12 = false
				p4.dependencies.dispatch(function(object)
					local centralOverlay = object:getState().CentralOverlay

					if centralOverlay ~= nil and centralOverlay.OverlayType ~= nil then
						return
					end

					object:dispatch(setCentralOverlay(centralOverlayType.SduiPromptModal, v10))
					v12 = true
				end)
				return v12
			end)
		end)
	end)

	return Promise.race({
		v7:catch(function(p5): boolean
			p4.dependencies.logger.reportError(
				sduiErrorType.ActionNetworkRequestFailed,
				{
					name = "FetchPrompts",
					message = `Prompts request failed: {tostring(p5)}`
				},
				p4.appPage
			)
			return false
		end),
		Promise.new(function(callback, p5, callback2)
			local thread = task.delay(defineFastInt / 1000, callback, false)
			callback2(function()
				task.cancel(thread)
			end)
		end)
	})
end

function v5.handler(p2, p3, p4)
	local actionParams = p2 and p2.actionParams or nil

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = "FetchPrompts", message = "Missing actionParams", propName = nil },
			p4.appPage
		)

		return
	end

	assert(actionParams, "actionParams must exist")

	local onSettled = actionParams.onSettled
	local function settle(p5)
		if typeof(onSettled) == "function" then
			onSettled(p5)
		end
	end

	local entryPoint = actionParams.entryPoint
	local v6

	if typeof(entryPoint) == "string" then
		v6 = appEventRsvpGoingsByAppEventRsvpGoing[entryPoint]
	end

	if v6 == nil then
		local formatted = `Invalid entryPoint: {tostring(entryPoint)}`
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = "FetchPrompts", message = formatted, propName = "entryPoint" },
			p4.appPage
		)

		if typeof(onSettled) == "function" then
			onSettled(false)
		end
	else
		local success, result = pcall(getEntryPointSurfaceConfig, v6)

		if success then
			local v7 = readClientAttributes(actionParams.clientAttributes)

			if v7 == nil then
				p4.dependencies.logger.reportError(
					sduiErrorType.InvalidActionParams,
					{
						name = "FetchPrompts",
						message = "Invalid clientAttributes",
						propName = "clientAttributes"
					},
					p4.appPage
				)

				if typeof(onSettled) == "function" then
					onSettled(false)
				end
			else
				if getSduiApiStore().isInFlight(result.configKey) then
					return
				end

				local configKey = result.configKey
				local v8 = false
				p4.dependencies.dispatch(function(object)
					local centralOverlay = object:getState().CentralOverlay
					v8 = centralOverlay ~= nil
						and centralOverlay.OverlayType == centralOverlayType.SduiPromptModal
						and centralOverlay.Arguments ~= nil
						and centralOverlay.Arguments.configKey == configKey
				end)

				if v8 then
					return
				end

				local includePushPermissionClientAttributes = actionParams.includePushPermissionClientAttributes == true
				fetchAndOpen(v6, result, v7, includePushPermissionClientAttributes, p4):andThen(settle)
			end
		else
			local formatted = `No surface config for entryPoint: {v6}`
			p4.dependencies.logger.reportError(
				sduiErrorType.InvalidActionParams,
				{ name = "FetchPrompts", message = formatted, propName = "entryPoint" },
				p4.appPage
			)

			if typeof(onSettled) == "function" then
				onSettled(false)
			end
		end
	end
end

return v5
