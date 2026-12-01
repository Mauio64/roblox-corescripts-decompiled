local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/SchoolInviteCandidates/DataHydration")
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

local getSchoolInviteCandidates = require("@game/CorePackages/Workspace/Packages/_Index/SchoolInviteCandidates/SchoolInviteCandidates/getSchoolInviteCandidates")
require("@game/CorePackages/Workspace/Packages/_Index/SchoolInviteCandidates/SchoolInviteCandidates/Types")

local function createInviteCandidatesStore()
	local dataResolver = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(p2, p3)
			return getSchoolInviteCandidates()
		end,
		queueProcessDelaySec = 0
	})

	return {
		getInviteCandidates = function(p2)
			return dataResolver.getAndFetchItem(p2)
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createInviteCandidatesStore
