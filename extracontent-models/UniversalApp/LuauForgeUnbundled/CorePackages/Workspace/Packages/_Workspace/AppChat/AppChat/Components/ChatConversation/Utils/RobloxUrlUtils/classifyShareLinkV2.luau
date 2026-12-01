local HttpService = game:GetService("HttpService")

local MomentsTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/MomentsTypes")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/NetworkingShareLinks")
local ShareLinkClassification = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/RobloxUrlUtils/ShareLinkClassification")
local ShareLinkV2Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/RobloxUrlUtils/ShareLinkV2Enums")

local FFlagAppChatPlusReferralAssetCard = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPlusReferralAssetCard")
local FFlagAppChatGenericShareLinkCard = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatGenericShareLinkCard")
local FFlagAppChatGenericShareLinkPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatGenericShareLinkPreview")
local shareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function getTargetIdType(p2)
	if p2 == "" then
		return nil
	end

	local success, result = pcall(HttpService.JSONDecode, HttpService, p2)

	if success and type(result) == "table" and result.targetIdType == shareLinkTargetIdType.FeedItemId then
		return shareLinkTargetIdType.FeedItemId
	end

	return nil
end

local function readNonEmptyString(value)
	if type(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

local function readAssetId(value)
	if type(value) == "number" and not (value <= 0) and math.floor(value) == value then
		return value
	end

	return nil
end

local function readLinkPreview(linkPreview)
	if type(linkPreview) ~= "table" then
		return nil
	end

	local title = linkPreview.title

	if type(title) ~= "string" or title == "" then
		title = nil
	end

	local description = linkPreview.description

	if type(description) ~= "string" or description == "" then
		description = nil
	end

	if title == nil and description == nil then
		return nil
	end

	local assetId = linkPreview.assetId

	if type(assetId) ~= "number" or assetId <= 0 or math.floor(assetId) ~= assetId then
		assetId = nil
	end

	return { title = title, description = description, assetId = assetId }
end

local function classifyShareLinkV2(data)
	if data.status == ShareLinkV2Enums.Status.Valid then
		if data.linkType == ShareLinkV2Enums.LinkType.Moments then
			local v5 = {
				type = ShareLinkClassification.Moment,
				momentId = data.targetId,
				targetIdType = 0
			}
			local customData = data.customData
			local feedItemId

			if customData ~= "" then
				local success, result = pcall(HttpService.JSONDecode, HttpService, customData)

				if
					success
					and type(result) == "table"
					and result.targetIdType == shareLinkTargetIdType.FeedItemId
				then
					feedItemId = shareLinkTargetIdType.FeedItemId
				end
			end

			v5.targetIdType = feedItemId
			return v5
		else
			if FFlagAppChatPlusReferralAssetCard and data.linkType == ShareLinkV2Enums.LinkType.Referral then
				return { type = ShareLinkClassification.PlusReferral, referrerId = data.targetId }
			end

			local v5 = { type = ShareLinkClassification.Unhandled, linkType = 0, preview = 0 }
			local v6 = if FFlagAppChatGenericShareLinkCard then data.linkType else nil
			v5.linkType = v6
			local v7 = if FFlagAppChatGenericShareLinkPreview then readLinkPreview(data.linkPreview) else nil
			v5.preview = v7
			return v5
		end
	else
		local v5 = { type = ShareLinkClassification.Invalid, linkType = 0, status = 0 }
		local v6 = if FFlagAppChatGenericShareLinkCard then data.linkType else nil
		v5.linkType = v6
		local v7 = if FFlagAppChatGenericShareLinkCard then data.status else nil
		v5.status = v7
		return v5
	end
end

return classifyShareLinkV2
