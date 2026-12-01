local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local HttpService = game:GetService("HttpService")

local MomentsTypes = require(parent.MomentsTypes)
require(parent.ShareLinksNetworking)
local ShareLinkClassification = require(script.Parent.ShareLinkClassification)
local ShareLinkV2Enums = require(script.Parent.ShareLinkV2Enums)

local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function getTargetIdType(customData: string) -- 1 equivalent call inferred from this helper
	if customData == "" then
		return nil
	end

	local success, result = pcall(HttpService.JSONDecode, HttpService, customData)

	if success and type(result) == "table" and result.targetIdType == ShareLinkTargetIdType.FeedItemId then
		return ShareLinkTargetIdType.FeedItemId
	end

	return nil
end

local function readNonEmptyString(value) -- 2 equivalent calls inferred from this helper
	if type(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

local function readAssetId(assetId) -- 1 equivalent call inferred from this helper
	if type(assetId) == "number" and not (assetId <= 0) and math.floor(assetId) == assetId then
		return assetId
	end

	return nil
end

local function readLinkPreview(linkPreview)
	if type(linkPreview) ~= "table" then
		return nil
	end

	local title = readNonEmptyString(linkPreview.title) -- inferred equivalent call
	local description = readNonEmptyString(linkPreview.description) -- inferred equivalent call

	if title == nil and description == nil then
		return nil
	end

	return {
		title = title,
		description = description,
		assetId = readAssetId(linkPreview.assetId) -- inferred equivalent call
	}
end

local function classifyShareLinkV2(data)
	if data.status == ShareLinkV2Enums.Status.Valid then
		if data.linkType == ShareLinkV2Enums.LinkType.Moments then
			return {
				type = ShareLinkClassification.Moment,
				momentId = data.targetId,
				targetIdType = getTargetIdType(data.customData) -- inferred equivalent call
			}
		else
			if FFlagAppChatPlusReferralAssetCard and data.linkType == ShareLinkV2Enums.LinkType.Referral then
				return { type = ShareLinkClassification.PlusReferral, referrerId = data.targetId }
			end

			local v = { type = ShareLinkClassification.Unhandled, linkType = 0, preview = 0 }
			local linkType

			if FFlagAppChatGenericShareLinkCard then
				linkType = data.linkType
			end

			v.linkType = linkType
			local preview

			if FFlagAppChatGenericShareLinkPreview then
				preview = readLinkPreview(data.linkPreview)
			end

			v.preview = preview
			return v
		end
	else
		local v = { type = ShareLinkClassification.Invalid, linkType = 0, status = 0 }
		local linkType

		if FFlagAppChatGenericShareLinkCard then
			linkType = data.linkType
		end

		v.linkType = linkType
		local status

		if FFlagAppChatGenericShareLinkCard then
			status = data.status
		end

		v.status = status
		return v
	end
end

return classifyShareLinkV2
