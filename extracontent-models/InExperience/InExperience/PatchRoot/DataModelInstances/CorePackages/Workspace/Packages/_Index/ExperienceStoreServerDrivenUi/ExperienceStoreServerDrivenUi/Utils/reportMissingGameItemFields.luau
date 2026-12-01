local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

require(parent.DataHydration)

local GameItemDetailsMissingFieldCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsMissingFieldCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)

local function getRequiredFields(p, p2)
	local hydration_data = p2.hydration_data

	if hydration_data == nil then
		return nil
	end

	if p.itemType == GameItemType.GamePass then
		local gamePass = hydration_data.gamePass
		local v

		if gamePass then
			v = gamePass[p.itemId]
		end

		if v == nil then
			return nil
		end

		local v2 = {
			{ name = "displayName", value = v.displayName },
			{ name = "displayIconImageAssetId", value = v.displayIconImageAssetId }
		}

		if v.isPurchasable then
			table.insert(v2, { name = "price", value = v.price })
		end

		return v2
	elseif p.itemType == GameItemType.DeveloperProduct then
		local gameDeveloperProduct = hydration_data.gameDeveloperProduct
		local v

		if gameDeveloperProduct then
			v = gameDeveloperProduct[p.itemId]
		end

		if v == nil then
			return nil
		end

		local v2 = {
			{ name = "name", value = v.name },
			{ name = "imageAssetId", value = v.imageAssetId }
		}

		if v.isPurchasable then
			table.insert(v2, { name = "priceInRobux", value = v.priceInRobux })
		end

		return v2
	else
		local gameSubscription = hydration_data.gameSubscription
		local v

		if gameSubscription then
			v = gameSubscription[p.itemId]
		end

		if v == nil then
			return nil
		end

		return {
			{ name = "name", value = v.name },
			{ name = "imageAssetId", value = v.imageAssetId },
			{ name = "priceDisplay", value = v.priceDisplay }
		}
	end
end

local function isMissing(value): boolean -- 1 equivalent call inferred from this helper
	return value == nil or value == "" or value == 0 or value == "0"
end

local function logMissingField(itemType: string, name: string) -- 2 equivalent calls inferred from this helper
	logCounter(GameItemDetailsMissingFieldCounter, 1, { itemType = itemType, field = name })
end

local function reportMissingGameItemFields(p, p2)
	if p2 == nil then
		return
	end

	local requiredFields = getRequiredFields(p, p2)

	if requiredFields == nil then
		logMissingField(p.itemType, "item") -- inferred equivalent call
	else
		for _, requiredField in requiredFields do
			if isMissing(requiredField.value) then -- inferred equivalent call
				logMissingField(p.itemType, requiredField.name) -- inferred equivalent call
			end
		end
	end
end

return reportMissingGameItemFields
