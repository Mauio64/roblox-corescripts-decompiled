local parent = script:FindFirstAncestor("GameTile").Parent
local GameDetailRodux = require(parent.GameDetailRodux)
local FetchGamePlayabilityAndProductInfo = GameDetailRodux.FetchGamePlayabilityAndProductInfo
local Http = require(parent.Http)
local RetrievalStatus = Http.Enum.RetrievalStatus

local VideoUtils = require(parent.VideoUtils)
local isVideoEligibleForPlayability = VideoUtils.isVideoEligibleForPlayability

local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function useIsVideoEligible(p, flag: boolean?)
	local v = useSelector(function(p2)
		return FetchGamePlayabilityAndProductInfo.GetFetchingStatus(p2, p)
	end)

	local v2 = useSelector(function(p2)
		return p2.PlayabilityStatus and p2.PlayabilityStatus[p] or nil
	end)

	return isVideoEligibleForPlayability(v == RetrievalStatus.Done, v2, flag)
end

return useIsVideoEligible
