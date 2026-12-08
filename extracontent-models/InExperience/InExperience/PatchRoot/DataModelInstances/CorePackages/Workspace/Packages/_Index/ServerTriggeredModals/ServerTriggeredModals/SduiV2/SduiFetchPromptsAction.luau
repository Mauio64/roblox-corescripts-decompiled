local parent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local CentralOverlay = require(parent.CentralOverlay)
local NotificationsUpsell = require(parent.NotificationsUpsell)
local Promise = require(parent.Promise)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SharedFlags = require(parent.SharedFlags)

local fetchPrompts = require(script.Parent.fetchPrompts)
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local PromptStyle = require(script.Parent.PromptStyle)
local getEntryPointSurfaceConfig = require(script.Parent.PromptsHandler.getEntryPointSurfaceConfig)

local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local FFlagPromptsImpressionUsesTitle = SharedFlags.FFlagPromptsImpressionUsesTitle
local FFlagSduiAllowNoConfigsBuilt = SharedFlags.FFlagSduiAllowNoConfigsBuilt
local defineFastInt = game:DefineFastInt("FetchPromptsActionTimeoutMs", 2000)

local appEventRsvpGoingsByAppEventRsvpGoing = {
	[PromptsEntryPoint.AppEventRsvpGoing] = PromptsEntryPoint.AppEventRsvpGoing
}

local SduiFetchPromptsAction = {}

function SduiFetchPromptsAction._buildPushPermissionClientAttributes()
	return NotificationsUpsell.PushPermissionClientAttributes.build()
end

local function reportInvalidParam(p, message: string, propName: string?) -- 4 equivalent calls inferred from this helper
	p.dependencies.logger.reportError(
		SduiErrorType.InvalidActionParams,
		{ name = "FetchPrompts", message = message, propName = propName },
		p.appPage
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

		if typeof(k) ~= "string" or typeName ~= "string" and typeName ~= "number" and typeName ~= "boolean" then
			return nil
		end

		result[k] = tostring(item)
	end

	return result
end

local function getAttributes(p, flag: boolean) -- 1 equivalent call inferred from this helper
	if flag then
		return SduiFetchPromptsAction._buildPushPermissionClientAttributes():andThen(function(items)
			if next(items) == nil then
				return nil
			end

			local clone = table.clone(p)

			for k, item in items do
				clone[k] = item
			end

			return clone
		end)
	end

	return Promise.resolve(p)
end

local function findStoredEntry(configKey: string, p: string)
	local data = getSduiApiStore().getData(configKey).data(false)

	if data == nil then
		return nil
	end

	for _, v in data do
		if typeof(v) == "table" and v.identifier == p then
			return v
		end
	end

	return nil
end

local function isPromptModalOpen(p, configKey: string) -- 1 equivalent call inferred from this helper
	local v = false
	p.dependencies.dispatch(function(object)
		local centralOverlay = object:getState().CentralOverlay
		v = centralOverlay ~= nil
			and centralOverlay.OverlayType == CentralOverlayType.SduiPromptModal
			and centralOverlay.Arguments ~= nil
			and centralOverlay.Arguments.configKey == configKey
	end)
	return v
end

local function openModalIfNoOverlay(p, p2) -- 1 equivalent call inferred from this helper
	local modalIfNoOverlay = false
	p.dependencies.dispatch(function(object)
		local centralOverlay = object:getState().CentralOverlay

		if centralOverlay ~= nil and centralOverlay.OverlayType ~= nil then
			return
		end

		object:dispatch(SetCentralOverlay(CentralOverlayType.SduiPromptModal, p2))
		modalIfNoOverlay = true
	end)
	return modalIfNoOverlay
end

local function fetchAndOpen(entryPoint, result, p, includePushPermissionClientAttributes: boolean, p2)
	local configKey = result.configKey

	local v = getAttributes(p, includePushPermissionClientAttributes):andThen(function(clientAttributes) -- inferred equivalent call
		if clientAttributes == nil then
			return false
		end

		local identifier = nil
		return fetchPrompts({
			entryPoint = entryPoint,
			surfaceKey = result.surfaceKey,
			configKey = configKey,
			clearOnEmptyResponse = true,
			allowNoConfigsBuilt = FFlagSduiAllowNoConfigsBuilt and true or nil,
			loadTimer = SduiLoadTimer.createLoadTimer(configKey),
			clientAttributes = clientAttributes,
			replaceOnFetch = nil,
			promptStyles = { PromptStyle.Modal }
		}, true, function(items)
			for _, item in items do
				if item.category == PromptStyle.Modal and item.identifier ~= nil then
					identifier = item.identifier
					break
				end
			end
		end):andThen(function()
			local modalId = identifier

			if modalId == nil then
				return false
			end

			return Promise.new(function(callback)
				task.defer(callback)
			end):andThen(function()
				local storedEntry = findStoredEntry(configKey, modalId)

				if
					storedEntry == nil
					or storedEntry.robloxComponentType == nil
					or storedEntry.config == nil
					or storedEntry.title == nil
				then
					return false
				end

				local v = {
					configKey = configKey,
					appPage = p2.appPage or result.appPage,
					modalId = modalId,
					modalType = 0
				}
				local modalType

				if FFlagPromptsImpressionUsesTitle then
					modalType = storedEntry.title
				else
					modalType = storedEntry.robloxComponentType
				end

				v.modalType = modalType
				return openModalIfNoOverlay(p2, v) -- inferred equivalent call
			end)
		end)
	end)

	return Promise.race({
		v:catch(function(p3): boolean
			p2.dependencies.logger.reportError(
				SduiErrorType.ActionNetworkRequestFailed,
				{
					name = "FetchPrompts",
					message = `Prompts request failed: {tostring(p3)}`
				},
				p2.appPage
			)
			return false
		end),
		Promise.new(function(callback, _, callback2)
			local thread = task.delay(defineFastInt / 1000, callback, false)
			callback2(function()
				task.cancel(thread)
			end)
		end)
	})
end

function SduiFetchPromptsAction.handler(p, _, p2)
	local actionParams = p and p.actionParams or nil

	if actionParams == nil then
		reportInvalidParam(p2, "Missing actionParams") -- inferred equivalent call
		return
	end

	assert(actionParams, "actionParams must exist")

	local onSettled = actionParams.onSettled
	local function settle(flag: boolean) -- 3 equivalent calls inferred from this helper
		if typeof(onSettled) == "function" then
			onSettled(flag)
		end
	end

	local entryPoint = actionParams.entryPoint
	local v

	if typeof(entryPoint) == "string" then
		v = appEventRsvpGoingsByAppEventRsvpGoing[entryPoint]
	end

	if v == nil then
		reportInvalidParam(p2, `Invalid entryPoint: {tostring(entryPoint)}`, "entryPoint") -- inferred equivalent call
		settle(false) -- inferred equivalent call
	else
		local success, result = pcall(getEntryPointSurfaceConfig, v)

		if success then
			local v2 = readClientAttributes(actionParams.clientAttributes)

			if v2 == nil then
				reportInvalidParam(p2, "Invalid clientAttributes", "clientAttributes") -- inferred equivalent call
				settle(false) -- inferred equivalent call
			else
				if getSduiApiStore().isInFlight(result.configKey) or isPromptModalOpen(p2, result.configKey) then -- inferred equivalent call
					return
				end

				local includePushPermissionClientAttributes = actionParams.includePushPermissionClientAttributes == true
				fetchAndOpen(v, result, v2, includePushPermissionClientAttributes, p2):andThen(settle)
			end
		else
			reportInvalidParam(p2, `No surface config for entryPoint: {v}`, "entryPoint") -- inferred equivalent call
			settle(false) -- inferred equivalent call
		end
	end
end

return SduiFetchPromptsAction
