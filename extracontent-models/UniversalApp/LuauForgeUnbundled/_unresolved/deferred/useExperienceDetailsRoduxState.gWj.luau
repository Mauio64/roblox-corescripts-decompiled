local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local url = require("@game/CorePackages/Workspace/Packages/Http").Url
local VerifiedBadges = require("@game/CorePackages/Workspace/Packages/_Workspace/ItemDetails/VerifiedBadges")
local useGameProductInfoSelector = require("@luauforge/bundled/cIx").useGameProductInfoSelector
local gameMediaImageType = require("@luauforge/bundled/cIA").GameMediaImageType
local memoize = require("@game/CorePackages/Workspace/Packages/AppCommonLib").memoize
local retrievalStatus = require("@game/CorePackages/Workspace/Packages/Http").Enum.RetrievalStatus
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums")
local useUiModeInfo = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useUiModeInfo
local uiMode = RobloxAppEnums.UiMode
local toLegacyGameInfoModel = require("@luauforge/bundled/dMJ").toLegacyGameInfoModel
local GameHydrationReact = require("@game/CorePackages/Workspace/Packages/GameHydrationReact")

local module4 = require("@luauforge/deferred/gSR")
local module5 = require("@luauforge/deferred/gWk")
local module6 = require("@luauforge/deferred/gWl")
local module7 = require("@luauforge/deferred/gWm")

local fFlagLuaAppEdpFixDefaultBanner = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppEdpFixDefaultBanner

local function generateDefaultEntry(p2)
	return {
		mediaType = gameMediaImageType.Image,
		imageId = url:getPlaceDefaultThumbnailUrl(p2, 768, 432)
	}
end

local v5 = memoize(function(items, p2, p3)
	local v6 = nil

	if items then
		for k, item in pairs(items) do
			if item.assetTypeId == gameMediaImageType.Image then
				v6 = item
				break
			end
		end
	end

	if fFlagLuaAppEdpFixDefaultBanner or v6 ~= nil then
		return v6
	end

	if p3 == retrievalStatus.Done then
		return {
			mediaType = gameMediaImageType.Image,
			imageId = url:getPlaceDefaultThumbnailUrl(p2, 768, 432)
		}
	end

	return nil
end)

local function useExperienceDetailsRoduxState(p2, p3)
	local v6 = GameHydrationReact.useGameIcon(p2.universeId)
	local v7 = v6 and { url = v6, imageSize = "150x150" } or nil
	local v8

	if module7() and module6() then
		local v9 = useUiModeInfo()

		local v10 = GameHydrationReact.useLargeGameIcon(p2.universeId)
		local v11 = v10 and { url = v10, imageSize = "512x512" } or nil
		v8 = useSelector(function(p4)
			if v9 and v9.uiMode == uiMode.TenFoot then
				local v12 = v11

				if v12 == nil then
					return {
						url = string.format("rbxthumb://type=GameIcon&id=%s&w=512&h=512", p2.universeId),
						imageSize = "512x512"
					}
				end

				return v12
			else
				local v12 = v7

				if v12 == nil then
					return {
						url = string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", p2.universeId),
						imageSize = "150x150"
					}
				end

				return v12
			end
		end)
	else
		local v9 = v7
		v8 = v9 == nil
			and {
				url = string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", p2.universeId),
				imageSize = "150x150"
			}
			or v9
	end

	local v9

	if fFlagLuaAppEdpFixDefaultBanner then
		v9 = nil
	else
		v9 = useSelector(function(p4)
			local fetchingStatus = module4.GetFetchingStatus(p4, p2.universeId)

			local v10 = v5(p4.GameMedia[p2.universeId], p2.placeId, fetchingStatus)

			if v10 then
				return v10.imageId
			end

			return nil
		end)
	end

	local v10 = GameHydrationReact.useGameInfo(p2.universeId)

	local v11 = React.useMemo(function()
		if v10 == nil or v10.rootPlaceId == nil then
			return nil
		end

		return (toLegacyGameInfoModel(v10))
	end, { v10 })

	local v12 = useSelector(function(p4)
		return p4.GameDetailsV2[p2.universeId]
	end)

	local v13 = useSelector(function(p4)
		return p4.GameDetailErrors[p2.universeId]
	end)
	local v14

	if fFlagLuaAppEdpFixDefaultBanner then
		v9 = useSelector(function(p4)
			local v15 = v5(p4.GameMedia[p2.universeId])

			if v15 then
				return v15.imageId
			end

			return nil
		end)

		v14 = useSelector(function(p4)
			local rootPlaceId = v12 and v12.rootPlaceId or v11 and v11.placeId or nil
			local fetchingStatus = module4.GetFetchingStatus(p4, p2.universeId)

			if v9 ~= nil or not rootPlaceId then
				return nil
			end

			if fetchingStatus == retrievalStatus.Done then
				return url:getPlaceDefaultThumbnailUrl(rootPlaceId, 768, 432)
			end

			return nil
		end)
	end

	local v15 = useSelector(function(p4)
		if module5() then
			return nil
		end

		return (VerifiedBadges.isCreatorOfGameVerified(p4, {
			universeId = p2.universeId,
			shouldUseV2GameDetails = true
		}))
	end)

	local v16 = useSelector(function(p4)
		return module4.GetFetchingStatus(p4, p2.universeId)
	end)

	local v17 = useGameProductInfoSelector(p2.universeId)

	local v18 = useSelector(function(p4)
		local gameSocialLink = p4.GameSocialLinks[p2.universeId]

		if gameSocialLink then
			return gameSocialLink.externalLinks
		end

		return nil
	end)

	local v19 = useSelector(function(p4)
		return p4.AgeRecommendations[p2.universeId]
	end)

	local v20 = useSelector(function(p4)
		return p4.CommunityLinks.ExperienceCommunityLinks[p2.universeId] or nil
	end)

	local v21 = useSelector(function(p4)
		return p4.GameFollowings[p2.universeId]
	end)

	local v22 = useSelector(function(p4)
		return p4.ExperienceNotificationsEnabled
	end)

	local v23 = {
		thumbnail = v8,
		bannerImageId = v9,
		defaultBannerUrl = nil,
		gameInfo = nil,
		gameDetail = nil,
		gameDetailError = nil,
		creatorVerified = nil,
		gameDetailsPageDataStatus = nil,
		gameProductInfo = nil,
		socialLinks = nil,
		ageRecommendations = nil,
		communityLink = nil,
		gameFollowings = nil,
		notificationsEnabled = nil
	}

	if not fFlagLuaAppEdpFixDefaultBanner then
		v14 = nil
	end

	v23.defaultBannerUrl = v14
	v23.gameInfo = v11
	v23.gameDetail = v12
	v23.gameDetailError = v13
	v23.creatorVerified = v15
	v23.gameDetailsPageDataStatus = v16
	v23.gameProductInfo = v17
	v23.socialLinks = v18
	v23.ageRecommendations = v19
	v23.communityLink = v20
	v23.gameFollowings = v21
	v23.notificationsEnabled = v22
	return v23
end

return useExperienceDetailsRoduxState
