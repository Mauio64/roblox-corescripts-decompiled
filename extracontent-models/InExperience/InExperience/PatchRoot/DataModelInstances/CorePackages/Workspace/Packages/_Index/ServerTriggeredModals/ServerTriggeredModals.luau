local SharedFlags = require(script.Parent.SharedFlags)
local SduiV2 = require(script.SduiV2)
local PromptsHandler = require(script.SduiV2.PromptsHandler)

local FFlagLuaAppsServerTriggeredModals = SharedFlags.FFlagLuaAppsServerTriggeredModals
local FFlagEnableProfileCompletion = SharedFlags.FFlagEnableProfileCompletion
local FFlagEnableSduiV2HomepagePrompts = SharedFlags.FFlagEnableSduiV2HomepagePrompts
local FFlagEnableHomepagePromptsForModalsAndBanners = SharedFlags.FFlagEnableHomepagePromptsForModalsAndBanners
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagEventRsvpPushUpsellEnabled = SharedFlags.FFlagEventRsvpPushUpsellEnabled

local ServerTriggeredModals = {
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = script["jest.config"]
}
local checkForSduiModal

if FFlagLuaAppsServerTriggeredModals then
	checkForSduiModal = require(script.CheckForSduiModal)
end

ServerTriggeredModals.CheckForSduiModal = checkForSduiModal
local sduiModal

if FFlagLuaAppsServerTriggeredModals then
	sduiModal = require(script.SduiModal)
end

ServerTriggeredModals.SduiModal = sduiModal
ServerTriggeredModals.PromptsContainer = require(script.PromptsContainer)
local checkForPrompts

if FFlagEnableSduiV2HomepagePrompts then
	checkForPrompts = require(script.CheckForPrompts)
end

ServerTriggeredModals.CheckForPrompts = checkForPrompts
ServerTriggeredModals.PromptsConstants = require(script.PromptsConstants)
ServerTriggeredModals.fetchPrompts = SduiV2.fetchPrompts
ServerTriggeredModals.PromptsEntryPoint = SduiV2.PromptsEntryPoint
ServerTriggeredModals.PromptStyle = SduiV2.PromptStyle
local usePromptEntries

if FFlagEnableHomepagePromptsForModalsAndBanners then
	usePromptEntries = SduiV2.usePromptEntries
end

ServerTriggeredModals.usePromptEntries = usePromptEntries
local promptsSystemBanner

if FFlagEnableHomepagePromptsForModalsAndBanners then
	promptsSystemBanner = require(script.PromptsSystemBanner)
end

ServerTriggeredModals.PromptsSystemBanner = promptsSystemBanner
local reportPromptImpression

if FFlagEnableProfileCompletion then
	reportPromptImpression = require(script.reportPromptImpression)
end

ServerTriggeredModals.reportPromptImpression = reportPromptImpression

ServerTriggeredModals.PromptsHandler = PromptsHandler.PromptsHandler
local edpGameLeavePromptsHandler

if FFlagEdpGameLeavePromptsHandlerEnabled then
	edpGameLeavePromptsHandler = require(script.SduiV2.EdpGameLeavePromptsHandler)
end

ServerTriggeredModals.EdpGameLeavePromptsHandler = edpGameLeavePromptsHandler
local edpOpenPromptsHandler

if FFlagEdpOpenPromptsHandlerEnabled then
	edpOpenPromptsHandler = require(script.SduiV2.EdpOpenPromptsHandler)
end

ServerTriggeredModals.EdpOpenPromptsHandler = edpOpenPromptsHandler
local chatPromptsHandler

if FFlagChatPushUpsellPromptsEnabled then
	chatPromptsHandler = require(script.SduiV2.ChatPromptsHandler)
end

ServerTriggeredModals.ChatPromptsHandler = chatPromptsHandler
local streamPromptsHandler

if FFlagNotificationStreamPromptsHandlerEnabled then
	streamPromptsHandler = require(script.SduiV2.StreamPromptsHandler)
end

ServerTriggeredModals.StreamPromptsHandler = streamPromptsHandler
local registerPromptsTriggerActions

if FFlagEventRsvpPushUpsellEnabled then
	registerPromptsTriggerActions = require(script.SduiV2.registerPromptsTriggerActions)
end

ServerTriggeredModals.registerPromptsTriggerActions = registerPromptsTriggerActions
return ServerTriggeredModals
