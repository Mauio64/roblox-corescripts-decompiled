local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local localToolSteps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/localToolSteps")
local unifiedMonetizationTool = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/unifiedMonetizationTool")

local studioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local studioManageGamePassTool = CreatorAgentChat.StudioManageGamePassTool
local studioManageSubscriptionTool = CreatorAgentChat.StudioManageSubscriptionTool
local studioManageMonetizationTool = CreatorAgentChat.StudioManageMonetizationTool

local function fromDevProduct(data)
	return {
		action = data.action,
		name = data.name,
		description = data.description,
		priceInRobux = data.priceInRobux,
		productId = data.productId,
		imageAssetId = data.imageAssetId
	}
end

local function asksToGoLive(p2): boolean
	return p2.createAndGoLive == true
end

local function fromGamePass(data)
	if data.createAndGoLive == true then
		return nil
	end

	local v5 = {
		action = data.action,
		name = data.name,
		description = data.description,
		priceInRobux = data.priceInRobux,
		imageAssetId = data.imageAssetId,
		itemKind = "gamePass",
		itemId = 0
	}

	local v6 = if data.gamePassId ~= nil then tostring(data.gamePassId) else nil
	v5.itemId = v6
	return v5
end

local function fromSubscription(data)
	if data.createAndGoLive == true then
		return nil
	end

	return {
		action = data.action,
		name = data.name,
		description = data.description,
		priceInRobux = data.priceInRobux,
		imageAssetId = data.imageAssetId,
		productType = data.productType,
		cancelRenewals = data.cancelRenewals,
		itemKind = "subscription",
		itemId = data.subscriptionId
	}
end

local function fromMonetization(rawInput)
	local kind = studioManageMonetizationTool.resolveKind(rawInput)
	local v5 = if kind ~= nil then unifiedMonetizationTool.toolsByKind[kind] else nil
	local v6 = if v5 ~= nil then v5.parseInput(rawInput) else nil

	if v6 == nil then
		return nil
	end

	if kind == "gamePass" then
		return fromGamePass(v6)
	elseif kind == "subscription" then
		return fromSubscription(v6)
	end

	return {
		action = v6.action,
		name = v6.name,
		description = v6.description,
		priceInRobux = v6.priceInRobux,
		productId = v6.productId,
		imageAssetId = v6.imageAssetId
	}
end

return {
	getFields = function(p2)
		local devProductToolName = localToolSteps.getDevProductToolName(p2)

		if devProductToolName == nil or p2 == nil then
			return nil
		end

		local rawInput = p2.rawInput

		if devProductToolName == "manage_monetization" then
			if studioManageMonetizationTool == nil then
				return nil
			end

			return fromMonetization(rawInput)
		elseif devProductToolName == "manage_game_pass" then
			local v5

			if studioManageGamePassTool ~= nil then
				v5 = studioManageGamePassTool.parseInput(rawInput)
			end

			if v5 == nil then
				return nil
			end

			return fromGamePass(v5)
		elseif devProductToolName == "manage_subscription" then
			local v5

			if studioManageSubscriptionTool ~= nil then
				v5 = studioManageSubscriptionTool.parseInput(rawInput)
			end

			if v5 == nil then
				return nil
			end

			return fromSubscription(v5)
		else
			local manageDevProductInput = studioManageDevProductTool.parseManageDevProductInput(rawInput)

			if manageDevProductInput == nil then
				return nil
			end

			return {
				action = manageDevProductInput.action,
				name = manageDevProductInput.name,
				description = manageDevProductInput.description,
				priceInRobux = manageDevProductInput.priceInRobux,
				productId = manageDevProductInput.productId,
				imageAssetId = manageDevProductInput.imageAssetId
			}
		end
	end
}
