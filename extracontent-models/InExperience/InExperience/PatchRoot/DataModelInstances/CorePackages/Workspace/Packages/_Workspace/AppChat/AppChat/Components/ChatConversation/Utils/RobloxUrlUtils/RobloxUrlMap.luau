local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local UrlMatching = require(parent.UrlMatching)

local Regex = UrlMatching.Regex

local FFlagAppChatResolveShareLinkV2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatEarlyTestingLinks = require(AppChat.Flags.FFlagAppChatEarlyTestingLinks)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

local v = { "ExperienceDetails" }
local pattern = FFlagAppChatGenericShareLinkCard and "[a-zA-Z0-9-]+" or "[a-fA-F0-9-]+"

local function isHexCode(value: string): boolean -- 2 equivalent calls inferred from this helper
	return string.match(value, "^[a-fA-F0-9-]+$") ~= nil
end

local function createGameLinkMessage(p)
	return {
		placeId = p.id,
		isEarlyTesting = FFlagAppChatEarlyTestingLinks and p.isEarlyTesting == "true" and true or nil
	}
end

local function createShareLinkMessage(data)
	if not FFlagAppChatResolveShareLinkV2 then
		return {
			shareLink = { linkId = data.code, linkType = data.type }
		}
	end

	if data.v == "v2" then
		return {
			shareLink = { linkId = data.code, version = 2 }
		}
	end

	if not data.type or FFlagAppChatGenericShareLinkCard and not isHexCode(data.code) then -- inferred equivalent call
		return nil
	end

	return {
		shareLink = { linkId = data.code, linkType = data.type, version = 1 }
	}
end

local queryParams

if FFlagAppChatResolveShareLinkV2 then
	queryParams = {
		{ name = "code", pattern = pattern },
		{ name = "type", pattern = Regex.oneOf(v), optional = true },
		{
			name = "v",
			pattern = Regex.oneOf({ "v2" }),
			optional = true
		}
	}
else
	queryParams = {
		{ name = "code", pattern = "[a-fA-F0-9]+" },
		{ name = "type", pattern = Regex.oneOf(v) }
	}
end

return {
	["/games"] = {
		pathParams = {
			{ name = "path", pattern = "games" },
			{ name = "id", pattern = "[0-9]+" },
			{ name = "name", pattern = "[a-zA-Z0-9_-]+", optional = true }
		},
		queryParams = FFlagAppChatEarlyTestingLinks and {
			{ name = "isEarlyTesting", pattern = "true", optional = true }
		} or nil,
		paramCallback = createGameLinkMessage
	},
	["/share"] = { queryParams = queryParams, paramCallback = createShareLinkMessage },
	["/plus-referral"] = FFlagAppChatPlusReferralAssetCard and {
		queryParams = queryParams,
		paramCallback = function(p)
			if not p.code or p.code == "" or FFlagAppChatGenericShareLinkCard and not isHexCode(p.code) then -- inferred equivalent call
				return nil
			end

			return {
				shareLink = { linkId = p.code, linkType = "PlusReferral", version = 2 }
			}
		end
	} or nil
}
