local parent = script:FindFirstAncestor("BuildExperience").Parent

local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
require(script.Parent.chatTypes)
local localToolSteps = require(script.Parent.localToolSteps)
local unifiedMonetizationTool = require(script.Parent.unifiedMonetizationTool)

local StudioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local StudioManageGamePassTool = CreatorAgentChat.StudioManageGamePassTool
local StudioManageSubscriptionTool = CreatorAgentChat.StudioManageSubscriptionTool
local StudioManageMonetizationTool = CreatorAgentChat.StudioManageMonetizationTool

local function fromDevProduct(data) -- 2 equivalent calls inferred from this helper
	return {
		action = data.action,
		name = data.name,
		description = data.description,
		priceInRobux = data.priceInRobux,
		productId = data.productId,
		imageAssetId = data.imageAssetId
	}
end

local function asksToGoLive(data): boolean -- 2 equivalent calls inferred from this helper
	return data.createAndGoLive == true
end

local function fromGamePass(data)
	if asksToGoLive(data) then -- inferred equivalent call
		return nil
	end

	local v = {
		action = data.action,
		name = data.name,
		description = data.description,
		priceInRobux = data.priceInRobux,
		imageAssetId = data.imageAssetId,
		itemKind = "gamePass",
		itemId = 0
	}
	local itemId

	if data.gamePassId ~= nil then
		itemId = tostring(data.gamePassId)
	end

	v.itemId = itemId
	return v
end

local function fromSubscription(data)
	if asksToGoLive(data) then -- inferred equivalent call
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
	local kind = StudioManageMonetizationTool.resolveKind(rawInput)
	local v

	if kind ~= nil then
		v = unifiedMonetizationTool.toolsByKind[kind]
	end

	local v2

	if v ~= nil then
		v2 = v.parseInput(rawInput)
	end

	if v2 == nil then
		return nil
	end

	if kind == "gamePass" then
		return fromGamePass(v2)
	elseif kind == "subscription" then
		return fromSubscription(v2)
	end

	return fromDevProduct(v2) -- inferred equivalent call
end

return {
	getFields = function(p)
		local devProductToolName = localToolSteps.getDevProductToolName(p)

		if devProductToolName == nil or p == nil then
			return nil
		end

		local rawInput = p.rawInput

		if devProductToolName == "manage_monetization" then
			if StudioManageMonetizationTool == nil then
				return nil
			end

			return (fromMonetization(rawInput))
		elseif devProductToolName == "manage_game_pass" then
			local v

			if StudioManageGamePassTool ~= nil then
				v = StudioManageGamePassTool.parseInput(rawInput)
			end

			if v == nil then
				return nil
			end

			return fromGamePass(v)
		elseif devProductToolName == "manage_subscription" then
			local v

			if StudioManageSubscriptionTool ~= nil then
				v = StudioManageSubscriptionTool.parseInput(rawInput)
			end

			if v == nil then
				return nil
			end

			return fromSubscription(v)
		else
			local manageDevProductInput = StudioManageDevProductTool.parseManageDevProductInput(rawInput)

			if manageDevProductInput == nil then
				return nil
			end

			return fromDevProduct(manageDevProductInput) -- inferred equivalent call
		end
	end
}
