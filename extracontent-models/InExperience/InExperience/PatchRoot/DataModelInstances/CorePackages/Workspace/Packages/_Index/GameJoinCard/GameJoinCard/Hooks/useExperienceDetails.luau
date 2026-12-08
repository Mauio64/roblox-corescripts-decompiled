local parent = script:FindFirstAncestor("GameJoinCard").Parent

local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)

local GameGetGameInfoStore = require(parent.DataHydration.GameGetGameInfoStore)
local GameGetPlayabilityStore = require(parent.DataHydration.GameGetPlayabilityStore)

local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local DataStatus = DataHydration.DataStatus

local computed = createComputed(function(): nil
	return nil
end)

local function useExperienceDetails(p: string?, flag: boolean?)
	if p == "" then
		p = nil
	end

	local v

	if p then
		v = GameGetGameInfoStore(false).getAndFetchGameInfo(p)
	end

	local v2

	if p and flag == true then
		v2 = GameGetPlayabilityStore(false).getAndFetchPlayability(p)
	end

	local v3 = if v then v.data else computed
	local v4 = useSignalState(v3)
	local v5 = if v then v.status else computed
	local v6 = useSignalState(v5)
	local v7 = if v2 then v2.data else computed
	local v8 = useSignalState(v7)

	if not v4 or v4.isUnavailable == true then
		v4 = nil
	end

	local name

	if v4 then
		name = v4.name
	end

	local v9 = {
		name = name,
		isLoading = v6 == DataStatus.NotReady,
		rootPlaceId = 0,
		playabilityStatus = 0
	}
	local rootPlaceId

	if v4 then
		rootPlaceId = v4.rootPlaceId
	end

	v9.rootPlaceId = rootPlaceId
	local playabilityStatus

	if v8 then
		playabilityStatus = v8.playabilityStatus
	end

	v9.playabilityStatus = playabilityStatus
	return v9
end

return useExperienceDetails
