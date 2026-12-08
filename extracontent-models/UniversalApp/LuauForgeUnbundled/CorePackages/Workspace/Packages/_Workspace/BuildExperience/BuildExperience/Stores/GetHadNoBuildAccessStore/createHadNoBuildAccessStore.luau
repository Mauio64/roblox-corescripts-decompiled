require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")
local createSessionScopedSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsUtils").createSessionScopedSignal
local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/LocalUserIdStore").LocalUserIdStore

local BuildAppStorage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Storage/BuildAppStorage")

local getCurrentUserId = localUserIdStore.getCurrentUserId

local function createHadNoBuildAccessStore()
	local sessionScopedSignal, v5 = createSessionScopedSignal(function()
		return BuildAppStorage.getHadNoBuildAccess(getCurrentUserId(false))
	end)

	local function setHadNoBuildAccess(p2)
		local currentUserId = getCurrentUserId(false)

		if (tonumber(currentUserId) or 0) <= 0 then
			return
		end

		BuildAppStorage.setHadNoBuildAccess(currentUserId, p2)
		v5(p2)
	end

	return {
		getHadNoBuildAccess = sessionScopedSignal,
		setHadNoBuildAccess = setHadNoBuildAccess
	}
end

return createHadNoBuildAccessStore
