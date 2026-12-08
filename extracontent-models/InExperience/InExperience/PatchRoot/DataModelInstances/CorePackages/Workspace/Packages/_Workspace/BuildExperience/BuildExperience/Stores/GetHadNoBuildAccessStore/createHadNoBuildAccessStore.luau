local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(parent.Signals)
local SignalsUtils = require(parent.SignalsUtils)
local createSessionScopedSignal = SignalsUtils.createSessionScopedSignal
local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore

local BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)

local getCurrentUserId = localUserIdStore.getCurrentUserId

local function createHadNoBuildAccessStore()
	local sessionScopedSignal, v = createSessionScopedSignal(function()
		return BuildAppStorage.getHadNoBuildAccess(getCurrentUserId(false))
	end)

	local function setHadNoBuildAccess(flag: boolean)
		local currentUserId = getCurrentUserId(false)

		if (tonumber(currentUserId) or 0) <= 0 then
			return
		end

		BuildAppStorage.setHadNoBuildAccess(currentUserId, flag)
		v(flag)
	end

	return { getHadNoBuildAccess = sessionScopedSignal, setHadNoBuildAccess = setHadNoBuildAccess }
end

return createHadNoBuildAccessStore
