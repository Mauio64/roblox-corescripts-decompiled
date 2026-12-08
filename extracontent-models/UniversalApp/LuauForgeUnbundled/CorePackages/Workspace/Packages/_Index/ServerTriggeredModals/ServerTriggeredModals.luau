local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SharedFlags")
local SduiV2 = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2")
local module3 = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/PromptsHandler")

local fFlagLuaAppsServerTriggeredModals = SharedFlags.FFlagLuaAppsServerTriggeredModals
local fFlagEnableProfileCompletion = SharedFlags.FFlagEnableProfileCompletion
local fFlagEnableSduiV2HomepagePrompts = SharedFlags.FFlagEnableSduiV2HomepagePrompts
local fFlagEnableHomepagePromptsForModalsAndBanners = SharedFlags.FFlagEnableHomepagePromptsForModalsAndBanners
local fFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local fFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local fFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local fFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local fFlagEventRsvpPushUpsellEnabled = SharedFlags.FFlagEventRsvpPushUpsellEnabled

local v6 = if fFlagLuaAppsServerTriggeredModals then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/CheckForSduiModal") else nil
local v7 = if fFlagLuaAppsServerTriggeredModals then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiModal") else nil
local v5 = {
	CheckForSduiModal = v6,
	SduiModal = v7,
	PromptsContainer = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/PromptsContainer"),
	CheckForPrompts = 0,
	PromptsConstants = 0,
	fetchPrompts = 0,
	PromptsEntryPoint = 0,
	PromptStyle = 0,
	usePromptEntries = 0,
	PromptsSystemBanner = 0,
	reportPromptImpression = 0,
	PromptsHandler = 0,
	EdpGameLeavePromptsHandler = 0,
	EdpOpenPromptsHandler = 0,
	ChatPromptsHandler = 0,
	StreamPromptsHandler = 0,
	registerPromptsTriggerActions = 0
}
local v8 = if fFlagEnableSduiV2HomepagePrompts then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/CheckForPrompts") else nil
v5.CheckForPrompts = v8
v5.PromptsConstants = require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/PromptsConstants")
v5.fetchPrompts = SduiV2.fetchPrompts
v5.PromptsEntryPoint = SduiV2.PromptsEntryPoint
v5.PromptStyle = SduiV2.PromptStyle
local v9 = if fFlagEnableHomepagePromptsForModalsAndBanners then SduiV2.usePromptEntries else nil
v5.usePromptEntries = v9

local v10 = if fFlagEnableHomepagePromptsForModalsAndBanners then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/PromptsSystemBanner") else nil
v5.PromptsSystemBanner = v10

local v11 = if fFlagEnableProfileCompletion then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/reportPromptImpression") else nil
v5.reportPromptImpression = v11

v5.PromptsHandler = module3.PromptsHandler

local v12 = if fFlagEdpGameLeavePromptsHandlerEnabled then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/EdpGameLeavePromptsHandler") else nil
v5.EdpGameLeavePromptsHandler = v12

local v13 = if fFlagEdpOpenPromptsHandlerEnabled then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/EdpOpenPromptsHandler") else nil
v5.EdpOpenPromptsHandler = v13

local v14 = if fFlagChatPushUpsellPromptsEnabled then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/ChatPromptsHandler") else nil
v5.ChatPromptsHandler = v14

local v15 = if fFlagNotificationStreamPromptsHandlerEnabled then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/StreamPromptsHandler") else nil
v5.StreamPromptsHandler = v15

local v16 = if fFlagEventRsvpPushUpsellEnabled then require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/registerPromptsTriggerActions") else nil
v5.registerPromptsTriggerActions = v16
return v5
