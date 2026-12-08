local parent = script:FindFirstAncestor("DataHydration").Parent

local SharedFlags = require(parent.SharedFlags)
local types = require(script.types)
local createUnreadStore = require(script.createUnreadStore)

local requestBuildSuggestions = require(script.BuildSuggestions.requestBuildSuggestions)

local StudioAskUserTool = require(script.StudioAskUserTool)

local StudioProposePlanTool = require(script.StudioProposePlanTool)
local SubagentTasks = require(script.SubagentTasks)
local StudioClientLogsTool = require(script.StudioClientLogsTool)
local StudioClientDataModelTools = require(script.StudioClientDataModelTools)
local StudioManageDevProductTool = require(script.StudioManageDevProductTool)
local FFlagBuildExperienceManageGamePass = SharedFlags.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlags.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = SharedFlags.FFlagBuildExperienceManageMonetizationTool
local PreviewSpecs = require(script.PreviewSpecs)

local CreatorAgentChat = {}
CreatorAgentChat.FFlagBuildAgentAdCampaignCard = require(script.FFlagBuildAgentAdCampaignCard)
CreatorAgentChat.FFlagBuildExperienceThoughtStatus = require(script.FFlagBuildExperienceThoughtStatus)
CreatorAgentChat.getCreatorAgentChatStore = require(script.getCreatorAgentChatStore)
CreatorAgentChat.getUnreadStore = require(script.getUnreadStore)
CreatorAgentChat.createUnreadStore = createUnreadStore
CreatorAgentChat.createCreatorAgentChatStore = require(script.createCreatorAgentChatStore)
CreatorAgentChat.createMockStore = require(script.createMockStore)
CreatorAgentChat.TurnStateReducer = require(script.turnState)
CreatorAgentChat.PublishToolUtils = require(script.publishToolUtils)
CreatorAgentChat.ResumeNotification = require(script.ResumeNotification)
CreatorAgentChat.StudioAskUserTool = StudioAskUserTool
CreatorAgentChat.StudioProposePlanTool = StudioProposePlanTool
CreatorAgentChat.SubagentTasks = SubagentTasks
CreatorAgentChat.SubagentTaskStatus = types.SubagentTaskStatus
CreatorAgentChat.SubagentTaskCategory = types.SubagentTaskCategory
CreatorAgentChat.RequestFailureKind = types.RequestFailureKind
CreatorAgentChat.StudioClientLogsTool = StudioClientLogsTool
CreatorAgentChat.StudioClientDataModelTools = StudioClientDataModelTools
CreatorAgentChat.StudioManageDevProductTool = StudioManageDevProductTool
local studioManageGamePassTool

if FFlagBuildExperienceManageGamePass then
	studioManageGamePassTool = require(script.StudioManageGamePassTool)
end

CreatorAgentChat.StudioManageGamePassTool = studioManageGamePassTool
local studioManageSubscriptionTool

if FFlagBuildExperienceManageSubscription then
	studioManageSubscriptionTool = require(script.StudioManageSubscriptionTool)
end

CreatorAgentChat.StudioManageSubscriptionTool = studioManageSubscriptionTool
local studioManageMonetizationTool

if FFlagBuildExperienceManageMonetizationTool then
	studioManageMonetizationTool = require(script.StudioManageMonetizationTool)
end

CreatorAgentChat.StudioManageMonetizationTool = studioManageMonetizationTool

CreatorAgentChat.ClientToolItems = require(script.ClientToolItems)
CreatorAgentChat.decodeAdCampaignEligibilityResult = require(script.decodeAdCampaignEligibilityResult)
CreatorAgentChat.classifyAdCampaignFailure = require(script.classifyAdCampaignFailure)
CreatorAgentChat.requestBuildSuggestions = requestBuildSuggestions
CreatorAgentChat.debug = require(script.debug)
CreatorAgentChat.experimentOverride = require(script.experimentOverride)
CreatorAgentChat.chatOpenTelemetry = require(script.chatOpenTelemetry)
local sendConfiguration = require(script.sendConfiguration)
CreatorAgentChat.captureSendConfiguration = sendConfiguration.capture
CreatorAgentChat.PreviewSpecs = PreviewSpecs
local AcpProtocol = require(script.Acp.AcpProtocol)
CreatorAgentChat.ErrorCodes = AcpProtocol.ErrorCodes
local resolveAcpUrl = require(script.Env.resolveAcpUrl)
CreatorAgentChat.resolveCreatorAgentAcp = resolveAcpUrl.resolveCreatorAgentAcp
return CreatorAgentChat
