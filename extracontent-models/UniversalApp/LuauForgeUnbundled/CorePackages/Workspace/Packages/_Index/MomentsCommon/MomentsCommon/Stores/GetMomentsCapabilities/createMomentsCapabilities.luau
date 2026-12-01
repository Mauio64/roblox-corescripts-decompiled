local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/Signals")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/SharedFlags")
local fFlagMomentsAutoplayAmpPolicy = SharedFlags.FFlagMomentsAutoplayAmpPolicy
local fFlagMomentsComments = SharedFlags.FFlagMomentsComments
local fFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local fFlagAXAvatarMomentsCreation = SharedFlags.FFlagAXAvatarMomentsCreation
local FFlagDebugForceEnableMoments = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Flags/FFlagDebugForceEnableMoments")
local FFlagMomentsParentTimeLimit = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Flags/FFlagMomentsParentTimeLimit")
local GetFIntMomentsNonInfiniteScrollLimit = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Flags/GetFIntMomentsNonInfiniteScrollLimit")

local createComputed = Signals.createComputed

local getAppPolicyStore = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/UniversalAppPolicy").GetAppPolicyStore

local function createMomentsCapabilities()
	local v5 = math.max(1, GetFIntMomentsNonInfiniteScrollLimit())

	local function policyCapability(p2)
		return createComputed(function(p3): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p3)
			return table.find(appPolicy.getMomentsFeatureList(), p2) ~= nil
		end)
	end
	local v6 = "moments_access"
	local computed = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
		return table.find(appPolicy.getMomentsFeatureList(), v6) ~= nil
	end)
	local v7 = "influencer_content"
	local computed2 = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
		return table.find(appPolicy.getMomentsFeatureList(), v7) ~= nil
	end)
	local v8 = "moments_creation"
	local computed3 = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
		return table.find(appPolicy.getMomentsFeatureList(), v8) ~= nil
	end)
	local v9

	if fFlagAXAvatarMomentsCreation then
		local v10 = "avatar_creation"
		v9 = createComputed(function(p2): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), v10) ~= nil
		end)
	end

	local v10

	if fFlagMomentsAutoplayAmpPolicy then
		local v11 = "auto_play"
		v10 = createComputed(function(p2): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), v11) ~= nil
		end)
	end

	local v11 = "engagement_metrics"
	local computed4 = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
		return table.find(appPolicy.getMomentsFeatureList(), v11) ~= nil
	end)
	local v12 = "moments_react"
	local computed5 = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
		return table.find(appPolicy.getMomentsFeatureList(), v12) ~= nil
	end)
	local v13 = fFlagMomentsComments or fFlagMomentsCommentsIxpEnabled
	local v14

	if v13 then
		local v15 = "comments_read"
		v14 = createComputed(function(p2): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), v15) ~= nil
		end)
	end

	local v15

	if v13 then
		local v16 = "comments_write"
		v15 = createComputed(function(p2): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), v16) ~= nil
		end)
	end

	local v16

	if v13 then
		local v17 = "comments_react"
		v16 = createComputed(function(p2): boolean
			if FFlagDebugForceEnableMoments then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), v17) ~= nil
		end)
	end

	local computed6 = createComputed(function(p2)
		return getAppPolicyStore(false).getAppPolicy(p2).getShowInContextPersonalizedRecommendationsMomentsFeed()
	end)

	local computed7 = createComputed(function(p2): boolean
		if FFlagDebugForceEnableMoments then
			return true
		end

		local momentsFeatureList = getAppPolicyStore(false).getAppPolicy(p2).getMomentsFeatureList()

		if next(momentsFeatureList) == nil then
			return true
		end

		return table.find(momentsFeatureList, "infinite_scroll") ~= nil
	end)

	local computed8 = createComputed(function(p2)
		return v5
	end)
	local v17

	if FFlagMomentsParentTimeLimit then
		v17 = createComputed(function(p2): boolean
			if require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Flags/FFlagDebugForceMomentsDailyLimit") then
				return true
			end

			local appPolicy = getAppPolicyStore(false).getAppPolicy(p2)
			return table.find(appPolicy.getMomentsFeatureList(), "moments_daily_limit") ~= nil
		end)
	end

	return {
		getHasMomentsAccess = computed,
		getIsInfluencerContentEnabled = computed2,
		getCanCreateMoments = computed3,
		getCanCreateAvatarMoments = v9,
		getIsAutoPlayEnabled = v10,
		getIsEngagementMetricsEnabled = computed4,
		getCanReactToMoments = computed5,
		getCanReadComments = v14,
		getCanWriteComments = v15,
		getCanReactToComments = v16,
		getCanShowPersonalizedRecommendationsEntryPoint = computed6,
		getIsInfiniteScrollEnabled = computed7,
		getMaxMomentsBeforeEndState = computed8,
		getHasDailyLimit = v17
	}
end

return createMomentsCapabilities
