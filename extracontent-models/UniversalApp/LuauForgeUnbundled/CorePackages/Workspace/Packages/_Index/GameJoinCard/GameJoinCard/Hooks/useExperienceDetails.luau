local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SignalsReact")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/DataHydration")

local GameGetGameInfoStore = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/DataHydration/GameGetGameInfoStore")
local GameGetPlayabilityStore = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/DataHydration/GameGetPlayabilityStore")

local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local dataStatus = DataHydration.DataStatus

local computed = createComputed(function(): nil
	return nil
end)

local function useExperienceDetails(p2, p3)
	if p2 == "" then
		p2 = nil
	end

	local v5 = if p2 then GameGetGameInfoStore(false).getAndFetchGameInfo(p2) else nil
	local v6 = if p2 and p3 == true then GameGetPlayabilityStore(false).getAndFetchPlayability(p2) else nil

	local v8 = if v5 then v5.data else computed
	local v9 = useSignalState(v8)
	local v11 = if v5 then v5.status else computed
	local v12 = useSignalState(v11)
	local v14 = if v6 then v6.data else computed
	local v15 = useSignalState(v14)

	if not v9 or v9.isUnavailable == true then
		v9 = nil
	end

	local v17 = if v9 then v9.name else nil
	local v16 = {
		name = v17,
		isLoading = v12 == dataStatus.NotReady,
		rootPlaceId = 0,
		playabilityStatus = 0
	}
	local v18 = if v9 then v9.rootPlaceId else nil
	v16.rootPlaceId = v18
	local v19 = if v15 then v15.playabilityStatus else nil
	v16.playabilityStatus = v19
	return v16
end

return useExperienceDetails
