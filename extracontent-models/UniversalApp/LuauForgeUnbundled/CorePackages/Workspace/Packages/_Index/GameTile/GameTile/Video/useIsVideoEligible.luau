local fetchGamePlayabilityAndProductInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/GameDetailRodux").FetchGamePlayabilityAndProductInfo
local retrievalStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Http").Enum.RetrievalStatus

local isVideoEligibleForPlayability = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/VideoUtils").isVideoEligibleForPlayability

local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RoactUtils").Hooks.RoactRodux.useSelector

local function useIsVideoEligible(p2, p3)
	local v5 = useSelector(function(p4)
		return fetchGamePlayabilityAndProductInfo.GetFetchingStatus(p4, p2)
	end)

	local v6 = useSelector(function(p4)
		return p4.PlayabilityStatus and p4.PlayabilityStatus[p2] or nil
	end)

	return isVideoEligibleForPlayability(v5 == retrievalStatus.Done, v6, p3)
end

return useIsVideoEligible
