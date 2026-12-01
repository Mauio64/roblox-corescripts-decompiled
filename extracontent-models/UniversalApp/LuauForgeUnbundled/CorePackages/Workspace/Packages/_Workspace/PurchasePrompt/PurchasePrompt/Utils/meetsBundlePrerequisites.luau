local Players = game:GetService("Players")

local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Misc/Constants")
local PurchaseError = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Enums/PurchaseError")

local saleLocationType = Constants.SaleLocationType

local function isSoldInUniverse(saleLocation, universeId): boolean
	if type(saleLocation) ~= "table" then
		return true
	end

	local saleLocationType2 = saleLocation.saleLocationType

	if saleLocationType2 == saleLocationType.ShopOnly then
		return false
	end

	if
		saleLocationType2 == saleLocationType.ExperiencesById
		or saleLocationType2 == saleLocationType.ShopAndExperiencesById
	then
		local universeIds = saleLocation.universeIds
		return type(universeIds) ~= "table" or table.find(universeIds, universeId) ~= nil
	end

	if saleLocationType2 ~= saleLocationType.ExperiencesDevApiOnly then
		return true
	end

	local universeIds = saleLocation.universeIds
	return type(universeIds) ~= "table" or #universeIds == 0 or table.find(universeIds, universeId) ~= nil
end

local function meetsBundlePrerequisites(data, p2, p3, p4, p5)
	local collectibleItemDetail = data.collectibleItemDetail
	local v5

	if collectibleItemDetail then
		if collectibleItemDetail.collectibleItemId == nil then
			v5 = false
		else
			v5 = collectibleItemDetail.collectibleItemId ~= ""
		end
	else
		v5 = collectibleItemDetail
	end

	local v6

	if collectibleItemDetail then
		if collectibleItemDetail.collectibleItemType == nil then
			v6 = false
		else
			v6 = collectibleItemDetail.collectibleItemType == "Limited"
		end
	else
		v6 = collectibleItemDetail
	end

	if v5 then
		if not v6 and p4 then
			return false, PurchaseError.AlreadyOwn
		end
	elseif p4 then
		return false, PurchaseError.AlreadyOwn
	end

	local v7

	if v5 then
		v7 = collectibleItemDetail.saleStatus == "OnSale"
	else
		v7 = data.product and data.product.isForSale
	end

	local v8

	if v5 then
		if collectibleItemDetail.lowestAvailableResaleProductId == nil then
			v8 = false
		else
			v8 = collectibleItemDetail.lowestAvailableResaleProductId ~= ""
		end
	else
		v8 = v5
	end

	if not (v7 or v8) then
		return false, PurchaseError.NotForSale
	end

	local universeId = if p5 then p5.universeId else nil

	if
		universeId ~= nil
		and v5
		and not (v8 or isSoldInUniverse(collectibleItemDetail.saleLocation, universeId))
	then
		return false, PurchaseError.NotForSaleHere
	end

	if p3 ~= nil and p2.robux ~= nil and p2.robux < p3 then
		return false, PurchaseError.NotEnoughRobux
	end

	if data.itemRestrictions == nil then
		return true, nil
	end

	for k, itemRestriction in data.itemRestrictions do
		if itemRestriction ~= "ThirteenPlus" then
			continue
		end

		if Players.LocalPlayer:GetUnder13() then
			return false, PurchaseError.Under13
		end

		break
	end

	return true, nil
end

return meetsBundlePrerequisites
