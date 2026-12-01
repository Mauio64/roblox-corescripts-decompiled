require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")

local GameItemDetailsMissingFieldCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Events/GameItemDetailsMissingFieldCounter")
local GameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")
local logCounter = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/logCounter")

local function getRequiredFields(p2, p3)
	local hydration_data = p3.hydration_data

	if hydration_data == nil then
		return nil
	end

	if p2.itemType == GameItemType.GamePass then
		local gamePass = hydration_data.gamePass
		local v5 = if gamePass then gamePass[p2.itemId] else nil

		if v5 == nil then
			return nil
		end

		local v6 = {
			{ name = "displayName", value = v5.displayName },
			{ name = "displayIconImageAssetId", value = v5.displayIconImageAssetId }
		}

		if v5.isPurchasable then
			table.insert(v6, { name = "price", value = v5.price })
		end

		return v6
	elseif p2.itemType == GameItemType.DeveloperProduct then
		local gameDeveloperProduct = hydration_data.gameDeveloperProduct
		local v5 = if gameDeveloperProduct then gameDeveloperProduct[p2.itemId] else nil

		if v5 == nil then
			return nil
		end

		local v6 = {
			{ name = "name", value = v5.name },
			{ name = "imageAssetId", value = v5.imageAssetId }
		}

		if v5.isPurchasable then
			table.insert(v6, { name = "priceInRobux", value = v5.priceInRobux })
		end

		return v6
	else
		local gameSubscription = hydration_data.gameSubscription
		local v5 = if gameSubscription then gameSubscription[p2.itemId] else nil

		if v5 == nil then
			return nil
		end

		return {
			{ name = "name", value = v5.name },
			{ name = "imageAssetId", value = v5.imageAssetId },
			{ name = "priceDisplay", value = v5.priceDisplay }
		}
	end
end

local function isMissing(p2): boolean
	return p2 == nil or p2 == "" or p2 == 0 or p2 == "0"
end

local function logMissingField(p2, p3)
	logCounter(GameItemDetailsMissingFieldCounter, 1, { itemType = p2, field = p3 })
end

local function reportMissingGameItemFields(p2, p3)
	if p3 == nil then
		return
	end

	local requiredFields = getRequiredFields(p2, p3)

	if requiredFields == nil then
		logCounter(GameItemDetailsMissingFieldCounter, 1, { itemType = p2.itemType, field = "item" })
	else
		for k, requiredField in requiredFields do
			local value = requiredField.value

			if value == nil or value == "" or value == 0 or value == "0" then
				logCounter(GameItemDetailsMissingFieldCounter, 1, {
					itemType = p2.itemType,
					field = requiredField.name
				})
			end
		end
	end
end

return reportMissingGameItemFields
