local parent = script.Parent
local parent2 = parent.Parent

local DataHydration = require(parent2.DataHydration)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver

local getSchoolInviteCandidates = require(parent.getSchoolInviteCandidates)
require(parent.Types)

local function createInviteCandidatesStore()
	local dataResolver = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(_: string, _)
			return getSchoolInviteCandidates()
		end,
		queueProcessDelaySec = 0
	})

	return {
		getInviteCandidates = function(p: string)
			return dataResolver.getAndFetchItem(p)
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createInviteCandidatesStore
