local parent = script.Parent.Parent
local Players = game:GetService("Players")

local Constants = require(parent.Misc.Constants)
local PurchaseError = require(parent.Enums.PurchaseError)

local SaleLocationType = Constants.SaleLocationType

local function isSoldInUniverse(saleLocation, universeId: number): boolean
	if type(saleLocation) ~= "table" then
		return true
	end

	local saleLocationType = saleLocation.saleLocationType

	if saleLocationType == SaleLocationType.ShopOnly then
		return false
	end

	if
		saleLocationType == SaleLocationType.ExperiencesById
		or saleLocationType == SaleLocationType.ShopAndExperiencesById
	then
		local universeIds = saleLocation.universeIds
		return type(universeIds) ~= "table" or table.find(universeIds, universeId) ~= nil
	end

	if saleLocationType ~= SaleLocationType.ExperiencesDevApiOnly then
		return true
	end

	local universeIds = saleLocation.universeIds
	return type(universeIds) ~= "table" or #universeIds == 0 or table.find(universeIds, universeId) ~= nil
end

local function meetsBundlePrerequisites(data, p, p2: number?, p3, p4)
	local collectibleItemDetail = data.collectibleItemDetail
	local v

	if collectibleItemDetail then
		if collectibleItemDetail.collectibleItemId == nil then
			v = false
		else
			v = collectibleItemDetail.collectibleItemId ~= ""
		end
	else
		v = collectibleItemDetail
	end

	local v2

	if collectibleItemDetail then
		if collectibleItemDetail.collectibleItemType == nil then
			v2 = false
		else
			v2 = collectibleItemDetail.collectibleItemType == "Limited"
		end
	else
		v2 = collectibleItemDetail
	end

	if v then
		if not v2 and p3 then
			return false, PurchaseError.AlreadyOwn
		end
	elseif p3 then
		return false, PurchaseError.AlreadyOwn
	end

	local v3

	if v then
		v3 = collectibleItemDetail.saleStatus == "OnSale"
	else
		v3 = data.product and data.product.isForSale
	end

	local v4

	if v then
		if collectibleItemDetail.lowestAvailableResaleProductId == nil then
			v4 = false
		else
			v4 = collectibleItemDetail.lowestAvailableResaleProductId ~= ""
		end
	else
		v4 = v
	end

	if not (v3 or v4) then
		return false, PurchaseError.NotForSale
	end

	local universeId

	if p4 then
		universeId = p4.universeId
	end

	if universeId ~= nil and v and not (v4 or isSoldInUniverse(collectibleItemDetail.saleLocation, universeId)) then
		return false, PurchaseError.NotForSaleHere
	end

	if p2 ~= nil and p.robux ~= nil and p.robux < p2 then
		return false, PurchaseError.NotEnoughRobux
	end

	if data.itemRestrictions == nil then
		return true, nil
	end

	for _, itemRestriction in data.itemRestrictions do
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
