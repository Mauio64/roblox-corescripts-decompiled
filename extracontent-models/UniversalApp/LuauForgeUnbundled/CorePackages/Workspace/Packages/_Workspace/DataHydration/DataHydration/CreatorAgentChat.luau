local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags")
local types = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/types")
local createUnreadStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/createUnreadStore")

local requestBuildSuggestions = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/BuildSuggestions/requestBuildSuggestions")

local StudioAskUserTool = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioAskUserTool")

local StudioProposePlanTool = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioProposePlanTool")
local SubagentTasks = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/SubagentTasks")
local StudioClientLogsTool = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioClientLogsTool")
local StudioClientDataModelTools = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioClientDataModelTools")
local StudioManageDevProductTool = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioManageDevProductTool")
local fFlagBuildExperienceManageGamePass = SharedFlags.FFlagBuildExperienceManageGamePass
local fFlagBuildExperienceManageSubscription = SharedFlags.FFlagBuildExperienceManageSubscription
local fFlagBuildExperienceManageMonetizationTool = SharedFlags.FFlagBuildExperienceManageMonetizationTool
local PreviewSpecs = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/PreviewSpecs")

local v5 = {}
v5.FFlagBuildAgentAdCampaignCard = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/FFlagBuildAgentAdCampaignCard")
v5.FFlagBuildExperienceThoughtStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/FFlagBuildExperienceThoughtStatus")
v5.getCreatorAgentChatStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/getCreatorAgentChatStore")
v5.getUnreadStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/getUnreadStore")
v5.createUnreadStore = createUnreadStore
v5.createCreatorAgentChatStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/createCreatorAgentChatStore")
v5.createMockStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/createMockStore")
v5.TurnStateReducer = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/turnState")
v5.PublishToolUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/publishToolUtils")
v5.ResumeNotification = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/ResumeNotification")
v5.StudioAskUserTool = StudioAskUserTool
v5.StudioProposePlanTool = StudioProposePlanTool
v5.SubagentTasks = SubagentTasks
v5.SubagentTaskStatus = types.SubagentTaskStatus
v5.SubagentTaskCategory = types.SubagentTaskCategory
v5.RequestFailureKind = types.RequestFailureKind
v5.StudioClientLogsTool = StudioClientLogsTool
v5.StudioClientDataModelTools = StudioClientDataModelTools
v5.StudioManageDevProductTool = StudioManageDevProductTool
local v6 = if fFlagBuildExperienceManageGamePass then require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioManageGamePassTool") else nil
v5.StudioManageGamePassTool = v6

local v7 = if fFlagBuildExperienceManageSubscription then require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioManageSubscriptionTool") else nil
v5.StudioManageSubscriptionTool = v7

local v8 = if fFlagBuildExperienceManageMonetizationTool then require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/StudioManageMonetizationTool") else nil
v5.StudioManageMonetizationTool = v8

v5.ClientToolItems = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/ClientToolItems")
v5.decodeAdCampaignEligibilityResult = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/decodeAdCampaignEligibilityResult")
v5.classifyAdCampaignFailure = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/classifyAdCampaignFailure")
v5.requestBuildSuggestions = requestBuildSuggestions
v5.debug = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/debug")
v5.experimentOverride = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/experimentOverride")
v5.chatOpenTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/chatOpenTelemetry")
v5.captureSendConfiguration = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/sendConfiguration").capture
v5.PreviewSpecs = PreviewSpecs
v5.ErrorCodes = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/Acp/AcpProtocol").ErrorCodes
v5.resolveCreatorAgentAcp = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/Env/resolveAcpUrl").resolveCreatorAgentAcp
return v5
